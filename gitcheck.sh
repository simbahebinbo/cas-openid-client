#!/bin/sh

git status -s | sed -n '/^[M,A]/p' | awk '{print $2}' > /tmp/file.tmp
sed -n '/\<cpp\>$/p' /tmp/file.tmp >> /tmp/fliter_file.tmp
sed -n '/\<c\>$/p' /tmp/file.tmp >> /tmp/fliter_file.tmp
sed -n '/\<cc\>$/p' /tmp/file.tmp >> /tmp/fliter_file.tmp
sed -n '/\<h\>$/p' /tmp/file.tmp >> /tmp/fliter_file.tmp
sed -n '/\<hpp\>$/p' /tmp/file.tmp >> /tmp/fliter_file.tmp
echo /tmp/fliter_file.tmp | cppcheck --enable=all --quiet  --template=gcc > /tmp/precheck.log
count=`cat /tmp/precheck.log | wc -l`
if [ count = 0 ]; then
   echo "代码检查通过！"
else
   cat /tmp/precheck.log
   exit -1
fi
