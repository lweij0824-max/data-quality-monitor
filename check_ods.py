#!/usr/bin/env python
# -*- coding: utf-8 -*-
import sys
import os
from azclient import login, wait_node, get_exec_id
from check_notification import get_yesterday


def check_ods(dt, session_id, exec_id):
    if wait_node(session_id, exec_id, "hdfs_to_ods_db") and wait_node(session_id, exec_id, "hdfs_to_ods_log"):
        os.system("bash check_ods.sh " + dt)


if __name__ == '__main__':
    argv = sys.argv
    session_id = login()
    exec_id = get_exec_id(session_id)

    if len(argv) >= 2:
        dt = argv[1]
    else:
        dt = get_yesterday()

    if exec_id:
        check_ods(dt, session_id, exec_id)
