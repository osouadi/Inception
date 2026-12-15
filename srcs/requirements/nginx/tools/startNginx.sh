#!/bin/bash

until nc -z wordpress 9000; do
	sleep 1
done

exec nginx -g "daemon off;"
