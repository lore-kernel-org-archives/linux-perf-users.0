Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397197;
	b=L3RG3e6XvPN3vjBf0nNifryW+0xhI/fTpNgH5T1F1A+INSuxQGdM1Z8YkPY3V+lQdTSN
	 yUbV7T0a757l/LCp44lOUX/9RYzNOSQc365HuG7bJTMLcWeQbHLowQU0NpyPSWEKLHOj+
	 8oZXzhlkUsQQzXgnEQI4uKGy9SkCJtKmwzNSU1kwmfvyra9a3t7QMUVmQMNFHTWns3uNF
	 e2+zihSJuDnqUZ9UP9cK5BL3tjUPzHZIlMtyXjGMI8uq99RCeybyK3ke5zNFfLX3PsKkF
	 EyQaC6nCMgiGPk8gEmR/V3O2J3602eCwtmJfaH130MJe3AI1FWWY5VxFYEf4DjLwXTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397197;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mUxH6LsvAtyHTiscoa4djgMbCBR1mVJNCmD5auJubas=;
	b=BW4um7CIQ/S4X5bjaLESEpZX7UImrwR5XSiErjiRfPcwBEIxnk45S+j7pvpFETqPJFRS
	 1/pQOUGUX7/RTqDxXfDWg0i9uyvD07w7qBKBoAv93GWj+Sb9jlHa3Aw7QS6AY8I6D+4s5
	 dX8y16MrEMHm4netB+OGISU+P+ZI9dhRVlE3a4jGBx4ugaQMzxONViEyznBfam9BKjnMA
	 0ApkrAf5IAmobKnYB9gqzXGs04WNUWEQw6kPtnKJApt5XNfZlv1UPZZxaCIxhso27KqGh
	 pnzz3Fg7gE/0RyRonk/qhlOSOCk/y1HjfwQECtHV7Hp7dJ8QSm2IiRR5qdcjd3WnNaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PJHgSNBR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B96E6606A32E
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 04:59:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PJHgSNBR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 822FC1F00936;
	Wed, 16 Dec 2026 04:59:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797397197;
	bh=mUxH6LsvAtyHTiscoa4djgMbCBR1mVJNCmD5auJubas=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PJHgSNBRATFt7+x33A0s2xayEd2+65d5mOW5iXpsgMvelhpOZH7YkCxtjTVYHkUxT
	 b4Qo/vtxFCjpSsqEyUvK2YL5Rla/uR7dz2O7TRtCZboXctCkyk0XWOBnSO2lShk0DI
	 0CNUmdfkr67mlk+SBBKtmlVYuphWB3ocTM6AVugSPfWh1gRl6r6xxzV31kR5gb5wM6
	 LwrAOz9/IIjqME7o49io/BerXLPlDOQD1wgjNz8UoHp4+7IobMm3k0siDmClT1mOhH
	 YGGfU9LXzG7WQFKvfy5nSAL8kCO7q8hftRFZI5gQraXoa7+WPeFTL67EXPuh5v1ObK
	 E9V7GVpraXgww==
Message-ID: <sashiko-outbox-272121@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/4] perf python: Add perfetto script to open
 profiles in the Perfetto UI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lalit Maganti" <lalitmaganti@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261216044632.519985-4-lalitmaganti@gmail.com>
References: <20261216044632.519985-1-lalitmaganti@gmail.com>
 <20261216044632.519985-4-lalitmaganti@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 04:59:57 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] perf python: secret trace URL leaked via browser argv in
  open_in_ui()
- [Medium] perf python: world-readable output file and path TOCTOU in
  perfetto.py
- [Low] perf python: single-threaded TraceServer lacks socket timeout in
  open_in_ui()
- [Low] perf python: full trace staged in /tmp and copied in main()
--

commit 21c23848e212f5d53ffbf6da58d7784c012bfe22
Author: Lalit Maganti <lalitmaganti@gmail.com>

perf python: Add perfetto script to open profiles in the Perfetto UI

This commit adds tools/perf/python/perfetto.py to convert perf.data
samples into a Perfetto trace file and serve it over localhost to the
Perfetto UI, along with a shell test.

> diff --git a/tools/perf/python/perfetto.py b/tools/perf/python/perfetto.py
> new file mode 100755
> index 0000000000000..a955213b6f162
> --- /dev/null
> +++ b/tools/perf/python/perfetto.py
> @@ -0,0 +1,645 @@

[ ... ]

> +class TraceServer(http.server.HTTPServer):
> +    """A HTTP server that serves a single trace file to the Perfetto UI.=
"""
> +
> +    def __init__(self, trace_path: str, origin: str) -> None:
> +        super().__init__(('127.0.0.1', UI_FETCH_PORT), TraceRequestHandl=
er)
> +        self.trace_path =3D trace_path
> +        # A random path, so that only the browser it is given to can fet=
ch the trace.
> +        self.trace_url_path =3D (f'/{uuid.uuid4().hex}/' +
> +                               urllib.parse.quote(os.path.basename(trace=
_path)))
> +        self.origin =3D origin
> +        self.served =3D False
> +
> +
> +class TraceRequestHandler(http.server.BaseHTTPRequestHandler):
> +    """Serves the trace of a TraceServer and nothing else."""
> +    server: TraceServer
> +
> +    def do_GET(self) -> None:  # pylint: disable=3Dinvalid-name
> +        """Serves the trace file if that is what was requested."""
> +        if self.path !=3D self.server.trace_url_path:
> +            self.send_error(http.HTTPStatus.NOT_FOUND)
> +            return
> +        with open(self.server.trace_path, 'rb') as trace:

[ ... ]

> +def open_in_ui(trace_path: str, origin: str) -> None:
> +    """Serves the trace on localhost until the Perfetto UI has fetched i=
t."""
> +    TraceServer.allow_reuse_address =3D True
> +    with TraceServer(trace_path, origin) as server:
> +        trace_url =3D f'http://127.0.0.1:{UI_FETCH_PORT}{server.trace_ur=
l_path}'
> +        url =3D f'{origin}/#!/?url=3D{urllib.parse.quote(trace_url, safe=
=3D"")}'
> +        if not webbrowser.open(url):

[Severity: Medium]
Does passing url directly to webbrowser.open() leak the secret trace path
through /proc/<pid>/cmdline?

TraceRequestHandler.do_GET() relies solely on matching trace_url_path to
authorize downloads, and Access-Control-Allow-Origin does not restrict
non-browser clients.  Another local user can read the URL from the
launcher's argv, fetch the trace, and mark server.served first.

Redirecting via a launch HTML file in a 0700 temporary directory, as
tools/perf/python/gecko.py does, keeps the secret path out of argv.

[ ... ]

> +        while not server.served:
> +            server.handle_request()

[Severity: Low]
Can a stalled connection to 127.0.0.1:9001 hang open_in_ui() indefinitely?

TraceServer uses single-threaded HTTPServer and TraceRequestHandler leaves
the socket timeout unset, so a client that connects without sending a
complete request line (such as a browser preconnect socket or another
local process) blocks handle_request() forever and starves the UI fetch.

Setting a finite timeout on TraceRequestHandler or switching to
ThreadingHTTPServer avoids the indefinite hang.

[ ... ]

> +    # Convert to a temporary file, so that the output is only written on=
ce the
> +    # conversion has succeeded.
> +    with tempfile.TemporaryFile() as tmp:
> +        try:
> +            nr_samples, nr_skipped =3D convert(args.input, tmp)

[Severity: Low]
Can staging the entire trace in tempfile.TemporaryFile() exhaust /tmp and
triple I/O on large recordings?

When /tmp is a size-limited tmpfs, writing the full trace there keeps the
entire output in memory and can fail with out-of-space errors even when
the target filesystem has space, before copying the whole file again into
args.output (which also leaves args.output truncated if interrupted).

Staging in a temporary file in the destination directory and atomically
renaming it with os.replace() avoids /tmp pressure and the extra copy.

[ ... ]

> +        tmp.seek(0)
> +        try:
> +            with open(args.output, 'wb') as out:
> +                shutil.copyfileobj(tmp, out)

[Severity: Medium]
Does open(args.output, 'wb') expose restricted profiling data as
world-readable?

perf record creates perf.data with 0600 permissions (and
tools/perf/python/export-to-sqlite.py similarly creates its output with
0o600), whereas open(..., 'wb') uses the default umask (typically 0644)
and follows existing symlinks.

In addition, TraceRequestHandler.do_GET() re-opens self.server.trace_path
by filename instead of serving an open file descriptor, so swapping
args.output with a symlink in a shared directory before the browser
fetches it can cause TraceServer to serve an arbitrary user-readable file.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216044632.5199=
85-1-lalitmaganti@gmail.com?part=3D3
