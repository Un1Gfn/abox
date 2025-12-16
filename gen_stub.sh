#!/bin/bash -eu

[ 1 -le "$#" ] || { echo "$0 APPID [APPID]..."; exit 1; }

f() {

	echo

	trash .gradle build/ app/build.gradle app/build || true

	( cd app; cat build.gradle.in | sed "s/@APPID@/$1/g" >build.gradle; )

	gradle assembledebug
	echo

	cp -v app/build/outputs/apk/debug/app-debug.apk stub_"$1".apk
	echo

}

for i in "$@"; do f "$i"; done; exit
