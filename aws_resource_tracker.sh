#!/bin/bash

echo "===== AWS Resource Report: $(date) ====="


#Author:Rithin Bajjuri
#
#Date:12/28/2025
#version:V1
#
#This script will report AWS Resource Usage
#################################

set -x


#AWS S3 Usage
#AWS EC2 Instance
#AWS Lambda
#AWS IAM users

#list s3 bucket 
echo "print list of s3 buckets"
aws s3 ls > resourceTracker

#list EC2 Instance
echo "print list of ec2 instances"
aws ec2 describe-instances | jq '.Reservations[].Instances[].InstanceId'

#list lambda
echo "print list of lambda functions"
aws lambda list-functions >> resourceTracker

#list IAM users
echo "print list of IAM Users"
aws iam list-users


