#!/bin/bash

generate_ip() {
    echo "$((RANDOM % 256)).$((RANDOM % 256)).$((RANDOM % 256)).$((RANDOM % 256))"
}

generate_status() {
    local codes=(200 201 400 401 403 404 500 501 502 503)
    echo "${codes[$((RANDOM % ${#codes[@]}))]}"
}

generate_method() {
    local methods=("GET" "POST" "PUT" "PATCH" "DELETE")
    echo "${methods[$((RANDOM % ${#methods[@]}))]}"
}

generate_url() {
    local paths=("/" "/home" "/about" "/contact" "/products" "/services"
                "/blog" "/admin" "/api/v1/users" "/images/photo.jpg")
    echo "${paths[$((RANDOM % ${#paths[@]}))]}"
}

generate_agent() {
    local agents=(
        "Mozilla/5.0 (Windows NT 10.0; Win64; x64)"
        "Google Chrome/91.0.4472.124"
        "Opera/9.80 (Windows NT 6.1; U; en) Presto/2.7.62 Version/11.01"
        "Safari/537.36"
        "Internet Explorer/11.0"
        "Microsoft Edge/91.0.864.59"
        "Crawler and bot"
        "Library and net tool"
    )
    echo "${agents[$((RANDOM % ${#agents[@]}))]}"
}

generate_referer() {
    local referers=(
        "-"
        "https://www.google.com"
        "https://www.yahoo.com"
        "https://www.bing.com"
        "https://example.com"
        "https://another-site.org"
    )
    echo "${referers[$((RANDOM % ${#referers[@]}))]}"
}

generate_timestamp() {
    local day=$1
    local hour=$((RANDOM % 24))
    local minute=$((RANDOM % 60))
    local second=$((RANDOM % 60))
    printf "[%02d/%s/%04d:%02d:%02d:%02d +0000]" "$day" "$(date +%b)" "$(date +%Y)" "$hour" "$minute" "$second"
}
