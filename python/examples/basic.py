"""Example: credentials come from HITECHCLOUD_LEGALDOCS_KEY."""

from hitechcloud_legaldocs import ApiError, Legaldocs


def main() -> None:
    client = Legaldocs()
    try:
        print(client.documents.list_documents())
    except ApiError as exc:
        print(f"HTTP {exc.status} {exc.code or ''}: {exc.message}")


if __name__ == "__main__":
    main()
