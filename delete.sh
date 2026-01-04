STACK_NAME=$1

if [ -z "$STACK_NAME" ]; then
  echo "Usage: ./delete.sh <stack-name>"
  exit 1
fi

aws cloudformation delete-stack \
  --stack-name $STACK_NAME

echo "Deleting stack: $STACK_NAME"