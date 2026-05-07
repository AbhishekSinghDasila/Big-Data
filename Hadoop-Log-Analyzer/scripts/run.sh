#!/bin/bash

start-dfs.sh
start-yarn.sh

hdfs dfs -mkdir -p /logs
hdfs dfs -put -f data/log.txt /logs

hdfs dfs -rm -r -f /logs_output

hadoop jar $HADOOP_HOME/share/hadoop/mapreduce/hadoop-mapreduce-examples-*.jar wordcount /logs /logs_output

hdfs dfs -cat /logs_output/part-r-00000 > output/result.txt

echo "Analysis complete. Check output/result.txt"
