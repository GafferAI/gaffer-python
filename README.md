# Gaffer Python SDK

The Gaffer Python SDK gives typed access to the [Gaffer API](https://gaffer.team) from Python 3.9+.
Every response is a [Pydantic](https://docs.pydantic.dev) model, so your editor knows each field.

## Installation

```sh
pip install git+https://github.com/GafferAI/gaffer-python.git
```

Pin a release so upgrades happen when you choose:

```sh
pip install git+https://github.com/GafferAI/gaffer-python.git@v1.0.1
```

In a `requirements.txt` or `pyproject.toml` dependency list, the same pin reads
`gaffer @ git+https://github.com/GafferAI/gaffer-python.git@v1.0.1`. With uv, use
`uv add git+https://github.com/GafferAI/gaffer-python.git --tag v1.0.1`.

## Usage

```python
from gaffer import Gaffer

client = Gaffer()  # reads GAFFER_API_KEY from the environment

players = client.players.search_players(name="ngolo")
for player in players.data:
    print(player.id, player.name)

style = client.style.get_player_style(players.data[0].id)
wide = style.traits.get("wide_attacker")
if wide:
    print(wide.value)
```

Traits are added and removed over time, so read them with `.get` and handle keys you don't
know. `client.style.list_style_traits()` returns the current set.

You can also pass the key directly with `Gaffer(api_key="...")`. Keep it out of source control;
an environment variable or a secrets manager is the safer place for it.

The client calls `https://api.gaffer.team`. To use another host, pass `base_url` or set `GAFFER_BASE_URL`.

## Async usage

Use `AsyncGaffer` and `await` each call. It takes the same arguments as `Gaffer`, has the same
methods, and returns the same models and exceptions:

```python
import asyncio

from gaffer import AsyncGaffer


async def main() -> None:
    async with AsyncGaffer() as client:
        players = await client.players.search_players(name="ngolo")
        print(players.data[0].name)


asyncio.run(main())
```

`async with` closes the client's connections when the block ends. If you keep a client around
instead, call `await client.close()` when you are done with it.

Requests on one client can run concurrently:

```python
async with AsyncGaffer() as client:
    profiles = await asyncio.gather(
        *(client.style.get_player_style(player_id) for player_id in [101, 102, 103])
    )
```

## Endpoints

| Method | Endpoint |
| --- | --- |
| `client.players.search_players(name, limit, offset)` | `GET /v1/players` |
| `client.players.get_player(id)` | `GET /v1/players/{id}` |
| `client.style.get_player_style(id, season, club_id)` | `GET /v1/players/{id}/style` |
| `client.style.get_similar_style_players(id, limit, min_evidence)` | `GET /v1/players/{id}/style/similar` |
| `client.style.compare_player_style(id, other_id)` | `GET /v1/players/{id}/style/compare/{other_id}` |
| `client.style.list_style_traits()` | `GET /v1/style/traits` |
| `client.style.search_style_players(trait, player_id, limit, min_evidence)` | `GET /v1/style/players` |
| `client.competitions.list_competitions(coverage, limit, offset)` | `GET /v1/competitions` |
| `client.health.get_health()` | `GET /health` |

Each parameter and response field is described in [`docs/`](docs): start from
[PlayersApi](docs/PlayersApi.md), [StyleApi](docs/StyleApi.md),
[CompetitionsApi](docs/CompetitionsApi.md) and [HealthApi](docs/HealthApi.md).

### Pagination

List endpoints take `limit` (1–100) and `offset`, and return a `pagination` block:

```python
offset = 0
while True:
    page = client.players.search_players(name="silva", limit=100, offset=offset)
    for player in page.data:
        print(player.name)
    if not page.pagination.has_more:
        break
    offset += page.pagination.limit
```

### Player ids from other providers

Endpoints that take a player id also accept an id from another provider via `id_source`:

```python
from gaffer import ExternalSource

player = client.players.get_player(5001, id_source=ExternalSource.TRANSFERMARKT)
```

### Seasons and clubs

By default a style profile covers the player's last finished season and the season in progress.
Choose other seasons with `season`, or narrow it to one club with `club_id`:

```python
style = client.style.get_player_style(101, season=["2023/24", "2024/25"])
style = client.style.get_player_style(101, club_id=11)
```

## Handling errors

A non-2xx response raises a subclass of `gaffer.ApiException`. The parsed
[problem details](https://www.rfc-editor.org/rfc/rfc9457) are on `e.data`:

```python
import gaffer

try:
    client.style.get_player_style(101)
except gaffer.NotFoundException as e:
    print(e.data.type, e.data.detail)
except gaffer.ApiException as e:
    print(e.status, e.data)
```

| Status | Exception |
| --- | --- |
| 400 | `BadRequestException` |
| 401 | `UnauthorizedException` |
| 403 | `ForbiddenException` |
| 404 | `NotFoundException` |
| 429 | `ApiException` |
| 5xx | `ServiceException` |

Invalid arguments, such as a one-letter name or a `limit` above 100, raise a
`pydantic.ValidationError` before any request is sent.

### Rate limits

A 429 response carries `Retry-After`, the number of seconds to wait:

```python
import time

try:
    page = client.players.search_players(name="silva")
except gaffer.ApiException as e:
    if e.status != 429:
        raise
    time.sleep(int(e.headers["Retry-After"]))
    page = client.players.search_players(name="silva")
```

Every response also carries `X-RateLimit-Limit`, `X-RateLimit-Remaining` and `X-RateLimit-Reset`.
Read them through the `_with_http_info` variant of any method:

```python
response = client.players.search_players_with_http_info(name="silva")
print(response.headers["X-RateLimit-Remaining"])
players = response.data
```

### Timeouts

Pass `_request_timeout` in seconds to any method, either one total or a `(connect, read)` pair:

```python
client.players.search_players(name="silva", _request_timeout=10)
```

## Requirements

Python 3.9 or newer.

## License

[MIT](LICENSE)
