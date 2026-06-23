# SPDX-FileCopyrightText: : 2017-2020 The PyPSA-Eur Authors
#
# SPDX-License-Identifier: MIT

from os.path import normpath, exists
from shutil import copyfile, move

from snakemake.remote.HTTP import RemoteProvider as HTTPRemoteProvider
HTTP = HTTPRemoteProvider()

if not exists("config.yaml"):
    copyfile("config.default.yaml", "config.yaml")

configfile: "config.yaml"

COSTS="data/costs.csv"

wildcard_constraints:
    simpl="[a-zA-Z0-9]*|all",
    clusters="[0-9]+m?|all",
    regions = "[wsc]*[-]*[0-9]*",
    ll="(v|c)([0-9\.]+|opt|all)|all",
    opts="[-+a-zA-Z0-9\.]*"

rule build_renewable_shapes:
    input:
        cutout_solar = config["renewable"]['solar']['cutout'] + ".nc",
        cutout_wind = config["renewable"]['onwind']['cutout'] + ".nc"
    output:
        renewable_shapes = 'resources/renewable_shapes_{regions}.geojson'
    log: "logs/build_renewable_shapes_{regions}.log"
    threads: 4
    resources: mem_mb=500
    script: "scripts/build_renewable_shapes_v2.py"

rule build_renewable_shapes_iteration:
    input:
        cutout_solar = config["renewable"]['solar']['cutout'] + ".nc",
        cutout_wind = config["renewable"]['onwind']['cutout'] + ".nc"
    output:
        renewable_shapes = 'resources/renewable_shapes_{regions}_iter.geojson'
    log: "logs/build_renewable_shapes_{regions}.log"
    threads: 4
    resources: mem_mb=500
    script: "scripts/build_renewable_shapes_iteration_v2.py"

rule build_all_renewable_shapes:
    input: expand("resources/renewable_shapes_{regions}.geojson", **config['scenario'])

rule build_all_renewable_shapes_iteration:
    input: expand("resources/renewable_shapes_{regions}_iter.geojson", **config['scenario'])
