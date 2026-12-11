import urllib.request
import json

USERNAME = "sanchitasingh-ops"
URL = f"https://api.github.com/users/{USERNAME}"

def fetch_profile():
    req = urllib.request.Request(URL, headers={"User-Agent": "DeveloperPortfolio-App"})
    with urllib.request.urlopen(req) as response:
        data = json.loads(response.read().decode("utf-8"))

    summary = {
        "login": data.get("login"),
        "name": data.get("name"),
        "public_repos": data.get("public_repos"),
        "followers": data.get("followers"),
        "profile_url": data.get("html_url"),
        "created_at": data.get("created_at")
    }

    with open("API/response.json", "w") as f:
        json.dump(summary, f, indent=4)

    print("API data fetched and saved to API/response.json:")
    print(json.dumps(summary, indent=4))

if __name__ == "__main__":
    fetch_profile()
