# Configuration
$ContainerName = "local_remote_db"
$DbUser = "remote_user"
$DbName = "remote_example"

Write-Host "Starting Test Suite..."

# Get all .sql files in the tests directory
$TestFiles = Get-ChildItem "tests\*.sql"

foreach ($file in $TestFiles) {
    Write-Host ""
    Write-Host "Running Test: $($file.Name)"
    Write-Host "----------------------------------------"

    # Read the file content and pipe it into the docker container
    Get-Content $file.FullName | docker exec -i $ContainerName psql -U $DbUser -d $DbName
}

Write-Host ""
Write-Host "All tests executed."