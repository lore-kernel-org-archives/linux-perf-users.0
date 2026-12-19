Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797650236;
	b=CJopJjOYjCU4ZGHtHYl0TCp+KwaK3icMTM0lvgmHhC94emDto7KlSf0kCVpoSFLkhFSI
	 ZJT8xj/HtPAd8Zwd0xTEprNh9aYBnGAe5xUaNebKdaRPh3G861orxEnqHqX86pxpAKKzl
	 FZbBRGO2OU7u9mcG7ayszPAF6BUCUokDXgm0+ZWY4x/H8V1LPZiKWt2CU+fALIXMXTcSu
	 BTQ1ZK2Tj3Gbh3HP4GXhdx8Fu5bAzB1rMjBuloc2eJEGPnRNFzWrZ5zSy+nnh6SezBRS/
	 Io4kRY8WjazaIE2FZ8+sNEGZnRBZUqdfa3nT4PwE7XVwCI4OyiM/vJ0vO11pumnb4Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797650236;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=O5dcAcR3aancEAEHo8uS4HEKdcQIwAeM7712JSXeZuU=;
	b=BBHigmnZFGHqWOwcx0hSUpgSlzkR5GIIjBw04/d9I6bSpAKcF4G971wC4VH0V0jffPRM
	 OV/syRx9ieWb3y2BYMEsYngZO4J/8QaUbiKWDsn6EIyG5khASoFvxFJ+Y6uZw+y0f/FOc
	 +0ULtQccrDkfOYXlRGHJp+0TSbkLHMOIP9jX+gz0SqFL79Nlr80nT9wISbVP/WX+LuoJs
	 RwlGELHexqF4w4hnO/6KKMFBfCQf6cwool5tNmPtcOnAdGka45Ey0UQTshqeXcpAxRBLr
	 Lyv0vImNLQTN09Q+TagCjDUMghJAJpjwa+MPF0OFU7xinf7dOdlQ9y2Lmt6GiXIAUpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dpL1FiAg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C568E606A331
	for <linux-perf-users@vger.kernel.org>; Sat, 19 Dec 2026 03:17:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dpL1FiAg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A0691F000D9;
	Sat, 19 Dec 2026 03:17:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797650236;
	bh=O5dcAcR3aancEAEHo8uS4HEKdcQIwAeM7712JSXeZuU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dpL1FiAgR2f+jRrLpMGCUSWd0XUsFSxhtVaz9pzlJWaYUEDwqnGYPigc3apfdJEVU
	 BcQgB9txCZOTUsbC75sK9sc1cf/xWLYZE0W1uqcDtYnShM433ZMwFRaYZGQWb3LVKL
	 VYqIg15+ElOq+fLnvWliiwEitwx/gWRM/f0Z9suhbYyDWX87xpWkJBxkUzDtKzNJ3e
	 8Pp0Y99Co0tM31M+gv+dJvBNEOwEW6XTMDH44x8UHGK6eGP1ppKAoFHexUAISb73Eq
	 Sp2ndI2P8SYI1m/bhh4lUe1qFDf1gDhAfC9y1tO3AerWpJzH00+TlmbJJT0J7pcchQ
	 dVXpMUwrUeMEw==
Message-ID: <sashiko-outbox-278944@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/4] perf python: Add perfetto script to open
 profiles in the Perfetto UI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lalit Maganti" <lalitmaganti@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261219030250.741496-4-lalitmaganti@gmail.com>
References: <20261219030250.741496-1-lalitmaganti@gmail.com>
 <20261219030250.741496-4-lalitmaganti@gmail.com>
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
Date: Sat, 19 Dec 2026 03:17:15 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] perf python: write_trace() calls os.replace() before flushing
  trace buffer
- [Low] perf python: unguarded os.unlink(tmp_path) in main() after
  os.replace()
- [Low] perf python: single-threaded TraceServer stalls on slow-drip
  connections
- [Low] perf python: negative sample_pid/tid below -1 raises ValueError
  in varint()
--

commit 2b1e32632c268a66dc7a6d8a5f8112144feef252
Author: Lalit Maganti <lalitmaganti@gmail.com>

perf python: Add perfetto script to open profiles in the Perfetto UI

This commit adds tools/perf/python/perfetto.py to convert perf.data samples
into Perfetto StackSample packets and serve the resulting trace to the
Perfetto UI on localhost, along with a shell test.

> diff --git a/tools/perf/python/perfetto.py b/tools/perf/python/perfetto.py
> new file mode 100755
> index 0000000000000..c4065f19fde50
> --- /dev/null
> +++ b/tools/perf/python/perfetto.py

[ ... ]

> +    def process_sample(self, sample: perf.sample_event) -> None:

[ ... ]

> +        stack_sample =3D b''
> +        pid, tid =3D sample.sample_pid, sample.sample_tid
> +        if NO_ID not in (pid, tid):
> +            self._update_names(pid, tid)
> +            stack_sample +=3D varint_field(StackSampleField.TASK_CONTEXT=
_IID, seq.task(pid, tid))

[Severity: Low]
Can a negative sample_pid or sample_tid other than -1 reach varint() here?

evsel__parse_sample_id() copies the raw 32-bit pid and tid from perf.data,
and tools/perf/util/python.c exposes them as signed T_INT values.  On a
corrupted or crafted perf.data file, a value below -1 passes the NO_ID
check and fails inside varint() with ValueError when out.append(value) is
called, aborting conversion.

Checking pid >=3D 0 and tid >=3D 0 would avoid passing negative integers to
varint().

[ ... ]

> +class TraceServer(http.server.HTTPServer):
> +    """A HTTP server that serves a single trace file to the Perfetto UI.=
"""

[ ... ]

> +class TraceRequestHandler(http.server.BaseHTTPRequestHandler):
> +    """Serves the trace of a TraceServer and nothing else."""
> +    server: TraceServer
> +    # Seconds a connection may stall, so that it cannot block the UI's f=
etch.
> +    timeout =3D 10

[Severity: Low]
Can a slow-drip local connection block the Perfetto UI fetch despite
timeout =3D 10?

TraceServer uses the single-threaded HTTPServer and open_in_ui() serves one
connection at a time via server.handle_request().  Because
BaseHTTPRequestHandler.timeout only sets a per-operation socket timeout, a
local peer trickling one byte every few seconds resets the timer on each
read and can hold the server indefinitely so the UI cannot fetch the trace.

Using ThreadingHTTPServer would keep a stalled connection from blocking
other requests.

[ ... ]

> +def write_trace(args: argparse.Namespace, trace: IO[bytes],
> +                tmp_path: str) -> bool:

[ ... ]

> +    try:
> +        os.replace(tmp_path, args.output)
> +    except OSError as err:
> +        print(f'Failed to write {args.output}: {err}', file=3Dsys.stderr)
> +        return False
> +    print(f'Wrote {nr_samples} samples to {args.output}')
> +    return True

[Severity: Medium]
Should trace.flush() be called before os.replace(tmp_path, args.output)?

main() wraps the temporary fd in a buffered stream via open(fd, 'w+b'), so
up to 8 KiB of trailing bytes remain in Python's buffer when os.replace()
publishes args.output.  The file on disk is truncated until do_GET() calls
trace.seek(0) or the with block closes trace.

If that deferred flush fails with ENOSPC or EIO, args.output has already
been overwritten with truncated data and the error escapes write_trace().
In --no-open mode it raises an uncaught traceback; in interactive mode
handle_error() swallows it in do_GET(), leaving open_in_ui() stuck waiting.

Flushing trace inside this try block before os.replace() ensures the full
file is written and flush errors are caught before publishing.

[ ... ]

> +    with open(fd, 'w+b') as trace:
> +        written =3D False
> +        try:
> +            written =3D write_trace(args, trace, tmp_path)
> +        finally:
> +            if not written:
> +                os.unlink(tmp_path)

[Severity: Low]
Can os.unlink(tmp_path) raise a spurious FileNotFoundError here if
write_trace() fails after os.replace()?

write_trace() prints the summary line after os.replace(tmp_path,
args.output) has already moved tmp_path away.  If that print() raises
BrokenPipeError or KeyboardInterrupt, written stays False and this finally
block unlinks the missing tmp_path, masking the original exception.

Suppressing FileNotFoundError on os.unlink(tmp_path) or printing after
written =3D True would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219030250.7414=
96-1-lalitmaganti@gmail.com?part=3D3
