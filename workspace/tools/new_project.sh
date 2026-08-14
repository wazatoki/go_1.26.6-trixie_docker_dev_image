#!/usr/bin/env bash
set -e
PROJECT_NAME="${1:-my_project}"

mkdir -p "${PROJECT_NAME}/cmd/${PROJECT_NAME}"
mkdir -p "${PROJECT_NAME}/internal/domain/"{entities,value_objects,services,repositories,exceptions}
mkdir -p "${PROJECT_NAME}/internal/usecases"
mkdir -p "${PROJECT_NAME}/internal/adapters/"{controllers,repositories,presenters}
mkdir -p "${PROJECT_NAME}/internal/infrastructure/"{db,web}
mkdir -p "${PROJECT_NAME}/tests/"{unit,integration}

cat <<EOF > "${PROJECT_NAME}/go.mod"
module ${PROJECT_NAME}
go 1.26
EOF

cat <<EOF > "${PROJECT_NAME}/cmd/${PROJECT_NAME}/main.go"
package main
import "fmt"

func main() {
	fmt.Println("Hello from Clean Architecture Go Project!")
}
EOF