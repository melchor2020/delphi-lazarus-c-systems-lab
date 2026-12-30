#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <curl/curl.h>

struct ResponseBuffer {
    char *data;
    size_t size;
};

static size_t write_cb(void *contents, size_t size, size_t nmemb, void *userp) {
    size_t realsize = size * nmemb;
    struct ResponseBuffer *mem = (struct ResponseBuffer *)userp;
    char *ptr = realloc(mem->data, mem->size + realsize + 1);
    if (!ptr) return 0;
    mem->data = ptr;
    memcpy(&(mem->data[mem->size]), contents, realsize);
    mem->size += realsize;
    mem->data[mem->size] = '\0';
    return realsize;
}

static void send_message(const char *url, const char *session_id, const char *msg) {
    CURL *curl = curl_easy_init();
    if (!curl) {
        fprintf(stderr, "Error: failed to initialize curl.\n");
        return;
    }

    char payload[1024];
    snprintf(payload, sizeof(payload),
             "{\"sessionId\":\"%s\",\"message\":\"%s\",\"source\":\"c-cli-client\"}",
             session_id, msg);

    struct ResponseBuffer resp = { malloc(1), 0 };
    resp.data[0] = '\0';

    struct curl_slist *headers = NULL;
    headers = curl_slist_append(headers, "Content-Type: application/json");

    curl_easy_setopt(curl, CURLOPT_URL, url);
    curl_easy_setopt(curl, CURLOPT_HTTPHEADER, headers);
    curl_easy_setopt(curl, CURLOPT_POSTFIELDS, payload);
    curl_easy_setopt(curl, CURLOPT_WRITEFUNCTION, write_cb);
    curl_easy_setopt(curl, CURLOPT_WRITEDATA, (void *)&resp);
    curl_easy_setopt(curl, CURLOPT_TIMEOUT, 15L);

    CURLcode res = curl_easy_perform(curl);
    if (res != CURLE_OK) {
        fprintf(stderr, "[Error] %s\n", curl_easy_strerror(res));
    } else {
        printf("AI Agent> %s\n\n", resp.data);
    }

    curl_slist_free_all(headers);
    curl_easy_cleanup(curl);
    free(resp.data);
}

int main(void) {
    const char *url = getenv("N8N_WEBHOOK_URL");
    const char *session = getenv("N8N_SESSION_ID");
    if (!url || strlen(url) == 0) {
        fprintf(stderr, "Set N8N_WEBHOOK_URL before running.\n");
        return 1;
    }
    if (!session) session = "pc-cli-001";

    char input[512];
    printf("=== n8n AI Agent CLI Chat (type 'exit' to quit) ===\n");
    while (1) {
        printf("You> ");
        if (!fgets(input, sizeof(input), stdin)) break;
        input[strcspn(input, "\r\n")] = '\0';
        if (strcmp(input, "exit") == 0) break;
        if (strlen(input) == 0) continue;
        send_message(url, session, input);
    }
    return 0;
}
