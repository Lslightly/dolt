#!/bin/bash
cd ./go/
ROOT=$(pwd)
PROJROOT=$ROOT/../../../../
logdir=$PROJROOT/logs/extgen/github.com/dolt
go build -a -gcflags=-m=2 ./... 2> $logdir/m2.log
cd $PROJROOT
go run ./cmd/escape_adapter -dir codeql-db/github.com/dolt/ext -src=$ROOT -movedToHeap $logdir/m2.log

