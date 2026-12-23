# Vendored third-party scripts (README.txt so that Jekyll never treats it as a page)

Served from this site instead of a public CDN so pages do not depend on unpkg / jsDelivr
being reachable, and so the versions are pinned. Files are the unmodified upstream builds.

| File | Library | Version | Licence | Source |
| --- | --- | --- | --- | --- |
| `vue.min.js` | [Vue.js](https://v2.vuejs.org) (production build, used by `sal.html`) | 2.7.14 | MIT | https://cdn.jsdelivr.net/npm/vue@2.7.14/dist/vue.min.js |

SHA-256:

```
d601f229247b261d18181988f7337b3f652165187f3c22a109821a50ea96a0f9  vue.min.js
```

To upgrade, download the new `dist/*.min.js` from the project's release, keep its licence
banner, overwrite the file here and update the table above.
