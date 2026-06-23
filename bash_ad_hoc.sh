#!/bin/bash

#PBS -l nodes=1:ppn=36           
#PBS -l walltime=6:00:00       
#PBS -l pmem=3gb                
#PBS -A lp_elect_gen_modeling group
#PBS -m abe                     
#PBS -M kristof.phillips@kuleuven.be

source activate pypsa-eur
echo "Activation OK"
cd $VSC_DATA/Renewable_clustering

snakemake -c 36 build_all_renewable_shapes_iteration
