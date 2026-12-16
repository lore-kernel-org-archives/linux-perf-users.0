Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397034;
	b=xdASJMLK729J8bYZCaFCYJ2GYgtB+KMfaUVVvazG9LtHDd3spd8/gK9bGFNLAvDuyYli
	 5Bqo9j9aCtXke8nhCZNrHBybY4qNLxBZl/PBsWwPlm3eFyboBrXfBTK2gWWefe8PVDxM1
	 dzR8aF4XUdgvbw7KRxapAd5QWbBoL6qY4iaonMf1UDiZGqiTQs+6XATalnpw643Wcqa17
	 N41UBs0HEF+1pMzyVrMu3QCABMiy8v8yByM0CTOylthWT6xtQDegE0thc+frJ9Kq9cVlD
	 TuLr8MhSO6y1rHq39fTjnClGY8A/H6OSRQluu4hWpBsGkNGNdflPWXC9dWLVBBGxulw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397034;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=K2RUNOqlC9EPfcFfWtwMZJ4avdRq1z6ZjLmdIhgmrNk=;
	b=0vpfkeLZq1/1tL0B/mf6s4x3jRN6k4/yinvEOlju7wBDO4+6erUun914lfKLXDTsihIf
	 4XCGXAQzGSx9UDdfxuzZ9aTXd7wVTU4x1uycZMWrjO6xBYjThjU+rFXYxbc5aLl/M3+vm
	 F1ihpy1j8VAco3TL+lzO0Yu5iC1R7ubpsCb/+hiYgeSfFR8aMgUP4GpCx1uJyfBZ0Rez0
	 iWbqnllKWiEzHXDWRWyyPsJQI236NZch/n0MdcDJzIk/B1aP0mYDOfMJHrpq7/HkAOdY0
	 dzSn9Hdsa4hST0B4hmgMeiE59slnUtUqUHQyk/YHxe6qiN9LxnecVaH7jb3qvPttlcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UTTwd+dg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0FAE606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 04:57:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UTTwd+dg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59BE61F0156C;
	Wed, 16 Dec 2026 04:57:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797397034;
	bh=K2RUNOqlC9EPfcFfWtwMZJ4avdRq1z6ZjLmdIhgmrNk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UTTwd+dgj3pfCLF1cQ+I/0N2p8/wfmr+WN605OIWWo1BB+aqBfytwDYy7N+P3/5qZ
	 ID8JcDBbZXYByqHkgBBRigybEGZStntEK6xqM8T1L8kqh74kf9kRReG58Ejdc3BX+d
	 wYNFVAMGj5y+hoMH+HGUA3e8K9ys186IKeQZUa6rWf11GYN/sONAL34azIOM5F58q5
	 n5Kbkr0QTiAUtGROr5SMPJh6B64IyJ17arWsr06y5J03JGwRpo3iFicImPRVUmfJeW
	 sAkjN4SMg5xyNiEj1fPWV1U/KHZ9LiHubIDjqAh0SKk70IHMvfrC2Y1VY2kB67IB1C
	 v93N6zPhaSMbg==
Message-ID: <sashiko-outbox-272115@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/4] perf python: Compress the traces of the perfetto
 script
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lalit Maganti" <lalitmaganti@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261216044632.519985-5-lalitmaganti@gmail.com>
References: <20261216044632.519985-1-lalitmaganti@gmail.com>
 <20261216044632.519985-5-lalitmaganti@gmail.com>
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
Date: Wed, 16 Dec 2026 04:57:14 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf python: mypy rejects TemporaryFile() passed to convert()
  BufferedIOBase
- [Low] perf python: convert() leaves compressor unclosed on
  input/session error
--

commit 384286541f1f848aec9f1f61a6e9ba00e1f66961
Author: Lalit Maganti <lalitmaganti@gmail.com>

perf python: Compress the traces of the perfetto script

This commit adds zstd and gzip compression support to perfetto.py via a
-c/--compression option (defaulting to auto), appends a matching extension
to the default output file name, and extends script_perfetto.sh to test
each supported compression mode.

> diff --git a/tools/perf/python/perfetto.py b/tools/perf/python/perfetto.py
> index a955213b6f162..12ef67db8e12f 100755
> --- a/tools/perf/python/perfetto.py
> +++ b/tools/perf/python/perfetto.py

[ ... ]

> @@ -527,10 +549,24 @@ class PerfettoWriter:
>                             varint_field(TracePacketField.TIMESTAMP_CLOCK=
_ID, clock))
> =20
> =20
> -def convert(input_path: str, out: BinaryIO) -> Tuple[int, int]:
> -    """Converts a perf.data file to a Perfetto trace written to out.
> +def open_output(raw: io.BufferedIOBase, compression: str) -> io.Buffered=
IOBase:
> +    """Returns a file that compresses what is written to it into raw."""
> +    if compression =3D=3D 'zstd':
> +        assert ZSTD is not None
> +        out: io.BufferedIOBase =3D ZSTD.ZstdFile(raw, mode=3D'wb', level=
=3DZSTD_LEVEL)
> +        return out
> +    if compression =3D=3D 'gzip':
> +        # No file name or time in the header, so the output is reproduci=
ble.
> +        return gzip.GzipFile(filename=3D'', mode=3D'wb', fileobj=3Draw,
> +                             compresslevel=3DGZIP_LEVEL, mtime=3D0)
> +    return raw
> +
> +
> +def convert(input_path: str, raw: io.BufferedIOBase, compression: str) -=
> Tuple[int, int]:
> +    """Converts a perf.data file to a Perfetto trace written to raw.
> =20
>      Returns the number of samples written and the number skipped."""
> +    out =3D open_output(raw, compression)
>      writer =3D PerfettoWriter(out)
>      session =3D perf.session(perf.data(input_path), sample=3Dwriter.proc=
ess_sample)
>      writer.session =3D session
> @@ -540,6 +576,9 @@ def convert(input_path: str, out: BinaryIO) -> Tuple[=
int, int]:
>      finally:
>          # Break the reference cycle through the bound method callback.
>          writer.session =3D None
> +        if out is not raw:
> +            # Flushes the compressor, without closing raw.
> +            out.close()
>      return writer.nr_samples, writer.nr_skipped

[Severity: Low]
Can convert() leave the compressor wrapper unclosed when perf.data() or
perf.session() raises?

open_output() runs before perf.session(perf.data(input_path), ...) and
outside the try/finally block, so an exception there skips out.close().

If an exception not caught inside main()'s with block propagates (such as
RuntimeError from an already-active perf.session), tmp closes before the
traceback releases convert()'s frame.  IOBase.__del__() then tries to flush
out into the closed tmp stream and raises an ignored ValueError.

Creating perf.data() and perf.session() before open_output(), or starting
the try/finally block right after open_output(), would ensure out is always
closed before raw.

[ ... ]

>      # Convert to a temporary file, so that the output is only written on=
ce the
>      # conversion has succeeded.
>      with tempfile.TemporaryFile() as tmp:
>          try:
> -            nr_samples, nr_skipped =3D convert(args.input, tmp)
> +            nr_samples, nr_skipped =3D convert(args.input, tmp, compress=
ion)
>          except (OSError, TypeError, ValueError) as err:
>              # The perf module reports events it cannot handle as TypeErr=
or or ValueError.
>              print(f'Failed to convert {args.input}: {err}', file=3Dsys.s=
tderr)

[Severity: Medium]
Does narrowing convert()'s raw parameter to io.BufferedIOBase break mypy
builds on older typeshed stubs?

In typeshed shipped with older mypy releases (such as mypy 1.0 on Debian 12
and mypy 1.9 on Ubuntu 24.04), tempfile.TemporaryFile() in binary mode is
typed as returning typing.IO[bytes], which is not a subtype of
io.BufferedIOBase.

Because tools/perf/Makefile.perf runs mypy by default whenever mypy is
installed and tools/perf/Build fails the build on any type error in
tools/perf/python/*.py, this causes an arg-type build failure on those
systems.

Typing the stream as Union[IO[bytes], io.BufferedIOBase] or a minimal
typing.Protocol with write() and close() would type-check on both older and
newer typeshed versions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216044632.5199=
85-1-lalitmaganti@gmail.com?part=3D4
