# LazyDroidHost demo 2

A tiny website with a big **2** in orange. Together with [demo 0](https://github.com/LazyDroidHost/lazy-droid-hosting-demo-0) and [demo 1](https://github.com/LazyDroidHost/lazy-droid-hosting-demo-1), it tests several websites on one phone with
[LazyDroidHost](https://github.com/LazyDroidHost/lazy-droid-hosting). The number and the color show which website
answered.

For a real example with a build step, see the
[main demo site](https://github.com/LazyDroidHost/lazy-droid-hosting-demo).

## Try it

In LazyDroidHost, tap **Add a website** and enter `LazyDroidHost/lazy-droid-hosting-demo-2` as the repository.

## Release a new version

```sh
git tag v0.1.1
git push origin v0.1.1
```

The [release workflow](.github/workflows/release.yml) packs `site/` into `site.zip` and publishes it. The start page
shows the version, so you can see when the phone has installed it.

## License

[0BSD](LICENSE): copy anything here, no credit needed.
