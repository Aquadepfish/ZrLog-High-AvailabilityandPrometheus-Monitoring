#!/bin/bash
TYPE=$1
HOSTNAME=$(hostname)
LOG_FILE="/var/log/keepalived.log"
MAIL_TO="2890288794@qq.com"

echo "$(date '+%Y-%m-%d %H:%M:%S') 节点 $HOSTNAME 状态变为: $TYPE" >> $LOG_FILE

case $TYPE in
  master)
    SUBJECT="【Keepalived告警】节点 $HOSTNAME 成为Master"
    BODY="时间: $(date '+%Y-%m-%d %H:%M:%S')\n节点: $HOSTNAME\n状态: 已切换为Master，接管VIP"
    ;;
  backup)
    SUBJECT="【Keepalived通知】节点 $HOSTNAME 成为Backup"
    BODY="时间: $(date '+%Y-%m-%d %H:%M:%S')\n节点: $HOSTNAME\n状态: 已切换为Backup"
    ;;
  fault)
    SUBJECT="【Keepalived告警】节点 $HOSTNAME 发生故障"
    BODY="时间: $(date '+%Y-%m-%d %H:%M:%S')\n节点: $HOSTNAME\n状态: 故障，请立即检查"
    ;;
esac

echo -e "$BODY" | s-nail -s "$SUBJECT" "$MAIL_TO"

