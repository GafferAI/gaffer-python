from __future__ import annotations

import os

from gaffer.api.competitions_api import CompetitionsApi
from gaffer.api.health_api import HealthApi
from gaffer.api.players_api import PlayersApi
from gaffer.api.style_api import StyleApi
from gaffer.api_client import ApiClient
from gaffer.configuration import Configuration
from gaffer.exceptions import ApiValueError


class Gaffer:
    def __init__(self, api_key: str | None = None, base_url: str | None = None) -> None:
        api_key = api_key or os.environ.get("GAFFER_API_KEY")
        if not api_key:
            raise ApiValueError(
                "Pass api_key= or set the GAFFER_API_KEY environment variable."
            )
        configuration = Configuration(
            host=base_url or os.environ.get("GAFFER_BASE_URL")
        )
        configuration.api_key["apiToken"] = api_key
        self.api_client = ApiClient(configuration)
        self.players = PlayersApi(self.api_client)
        self.style = StyleApi(self.api_client)
        self.competitions = CompetitionsApi(self.api_client)
        self.health = HealthApi(self.api_client)
