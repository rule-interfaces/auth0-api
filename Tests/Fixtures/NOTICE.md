# Notice

`openapi.json` in this folder is Auth0's description of its Management API, copied from
https://github.com/auth0/docs-v2 at commit `60b3ea46db18`, where it is
`main/docs/oas/management/v2/management-api-oas.json`. It was copied on 27 December 2026. The repository is archived;
the file was then byte-identical to the one at its last commit, `26e2c290bf8d44f7c354282f85775e353f39c330`
(13 October 2026), and no newer copy under a licence that allows one was found. The repository is licensed under the MIT
License, the text of which is in `LICENSE`, unchanged from that repository.

The file was not changed.

Since then the weekly update (`.github/workflows/update.yml`) copies the files again, from the addresses in `source.json`, so the commit and dates above are those of the first copy, and the history of each file says when its present copy was made.

## Corrections

The generator reads the description with the corrections of `profile.json`.

| Correction | Source |
|---|---|
| a part of `GET /events` is the event's name and its data, `event` and `data`, not one object with `type` | the description of `EventStreamSubscribeEventsResponseContent`: `type` is added by Auth0's SDK from the SSE `event` field; `management/events/client.go` of https://github.com/auth0/go-auth0 does so, and `main/docs/customize/events/consume-events-with-events-api.mdx` of auth0/docs-v2 shows the messages on the wire |
| the `error` message of that stream is no part | the router gives an event named `error` as the failure of the stream |

`x-lists` is no correction: it names the calls that give a list `list`, after the description's own `x-operation-name`.
The names of `steps` and `operations` in `profile.json` are this package's own.

The shape of a refusal (`statusCode`, `error`, `errorCode`, `message`) is not in the description. It follows
`tests/management/jobs.test.ts` of https://github.com/auth0/node-auth0.
