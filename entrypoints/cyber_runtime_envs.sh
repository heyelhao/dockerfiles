#!/bin/bash

CYBER_ENVS=/map/cybers/env.sh
# 如果存在 env.sh，则执行它
if [ -f $CYBER_ENVS ]; then
    echo "sourcing $CYBER_ENVS"
    source $CYBER_ENVS
fi

# 执行传递给容器的命令
exec "$@"