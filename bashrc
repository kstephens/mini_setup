#!/bin/bash

for _ms_f in ~/.mini_setup/bashrc.d/*
do
  . "$_ms_f"
done
unset _ms_f
