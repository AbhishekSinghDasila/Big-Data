#!/bin/bash

echo "Starting Hadoop services..."
start-dfs.sh
start-yarn.sh

echo "Creating HDFS directory..."
hdfs dfs -mkdir -p /wordcount_input

echo "Uploading data..."
hdfs dfs -put -f data/input.txt /wordcount_input

echo "Removing old output..."
hdfs dfs -rm -r -f /wordcount_output

echo "Running WordCount job..."
hadoop jar $HADOOP_HOME/share/hadoop/mapreduce/hadoop-mapreduce-examples-*.jar wordcount /wordcount_input /wordcount_output

echo "Fetching output..."
hdfs dfs -cat /wordcount_output/part-r-00000 > output/result.txt

echo "Done. Output saved in output/result.txt"
