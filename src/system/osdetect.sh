#!/usr/bin/env bash

detect_package_manager() {

	if command -v apt >/dev/null 2>&1; then
		# shellcheck disable=SC2034
		PACKAGE_MANAGER="apt"
		if PACKAGE_MANAGER="apt"
		then
			collect_success_metric "apt"
		else
			collect_failure_metric "apt"
			return 1
		fi


	elif command -v dnf >/dev/null 2>&1; then
		# shellcheck disable=SC2034
		PACKAGE_MANAGER="dnf"
		if PACKAGE_MANAGER="dnf"
		then
			collect_success_metric "dnf"
		else
			collect_failure_metric "dnf"
			return 1
		fi

	elif command -v zypper >/dev/null 2>&1; then
		# shellcheck disable=SC2034
		PACKAGE_MANAGER="zypper"
		if PACKAGE_MANAGER="zypper"
		then
			collect_success_metric "zypper"
		else
			collect_failure_metric "zypper"
			return 1
		fi


	else
		echo "Unsupported distribution"
		exit 1
	fi
}
