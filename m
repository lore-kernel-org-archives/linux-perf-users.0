Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797649846;
	b=qvPHPanfLbV2dWUEoaE6waX5tnU/ZEBeIrcWmGIy31pBz9EbHojbpUVQsQndxlmaEXpT
	 0690ec4nfZIsOeapEEXsOYOuLwNuc9N7WL24dWIHJvhL/5OCg5CrUkuCApPs5TDO/LFV3
	 r+QXtQLXr3c1zWKSDCOWKBfOxQa9t3ORlt9t8QLFodLsBDfGrEvzB0TIddJnc2tjuNV0r
	 ztzlnzHbMHE3tm+clXw/D1VVui8kpMjMiuO0q3HMGuWtaZciOrEy+AUOEcuNaQsKODlMs
	 +8ltx7TUm9KXhYsroDnWQJL8sMSu96M8szYOWgBDa0rxEmUmx8iAYXAGhyBoToxy1zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797649846;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Lqx7BkVB5MjvxYHcq0oQjtkWT4FNtor4m1DmRTmwm88=;
	b=40Dnvq/2ivXbrIRDCEoFmWmA9pd++9iUbSUOwteSyP2mcS8eEiXPhYgy/00dmx+zvnkA
	 FVc7Ux4XkmY7YKff1vteX1e3GUpVUc7c4/piUaXydZdsx+yiVJWGBlkCcIRkq+kOd9k3y
	 PhEN1wvSln2NJqtdtpveTE/H9wGnU1I3vmf3QwiGq4aNQZ4gd68PS1vmFglmYWTYILc+M
	 A0xYd/h1g/aKUjnk2UZ1W7o6y8RsjU4SpfTQVjlWpwkAZRi/y8U0f6HahvKfk1/kUUEWF
	 K/8IfsUcGnXmbfmZqty0mDikFbxoSQO6/wwg9TwXBcYBqBdUU17gJNOVfkunkpLzpZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=du9mRCMW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80797606A32D
	for <linux-perf-users@vger.kernel.org>; Sat, 19 Dec 2026 03:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=du9mRCMW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11A821F000D9;
	Sat, 19 Dec 2026 03:10:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797649846;
	bh=Lqx7BkVB5MjvxYHcq0oQjtkWT4FNtor4m1DmRTmwm88=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=du9mRCMWj1cf36Nyk32nEfQVWNIrPbIM/wYmlOba2vbiLBZSbgxJC+wBpLI/SBgP8
	 H/eotcZxlSrAEPbhAZlSDIS4JM0eZFLW7Yz8RSAVhOGF5BAvZl63OJ+lAZGZYpG5BX
	 4g2LNLdzmnDZtK5NEi+O9+1tpZn8CO4IUuPAaKMXrf3tFj580I28ccg0y2GYdUVlZK
	 woyaHkgfnfoY4j6sUT+CS2yTh9taS5oZlUMWWeczGISnEIsNKxYKPyrVKJrrJj4CMV
	 PRgfNoF3cmJiQnxIeKi4YFDIU502JLbVP/LLgOD6y1jcN/cpy0ltp4++tILiv8dR61
	 NJB1XsASfbgwA==
Message-ID: <sashiko-outbox-278943@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/4] perf python: Compress the traces of the perfetto
 script
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lalit Maganti" <lalitmaganti@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261219030250.741496-5-lalitmaganti@gmail.com>
References: <20261219030250.741496-1-lalitmaganti@gmail.com>
 <20261219030250.741496-5-lalitmaganti@gmail.com>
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
Date: Sat, 19 Dec 2026 03:10:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf python: missing trace.flush() before os.replace() in
  write_trace()
--

commit 7b7c85c4f0386708c3f564000ffa0d126f2978c4
Author: Lalit Maganti <lalitmaganti@gmail.com>

perf python: Compress the traces of the perfetto script

This commit adds zstd and gzip compression to tools/perf/python/perfetto.py
via a new -c/--compression option (defaulting to auto) and updates the shell
test to verify each supported compression format.

> diff --git a/tools/perf/python/perfetto.py b/tools/perf/python/perfetto.py
> index c4065f19fde50..bd240c544b2ff 100755
> --- a/tools/perf/python/perfetto.py
> +++ b/tools/perf/python/perfetto.py

[ ... ]

> +def convert(input_path: str, raw: IO[bytes], compression: str) -> Tuple[=
int, int]:
> +    """Converts a perf.data file to a Perfetto trace written to raw.
> =20
>      Returns the number of samples written and the number skipped."""
> -    writer =3D PerfettoWriter(out)
> -    session =3D perf.session(perf.data(input_path), sample=3Dwriter.proc=
ess_sample)
> -    writer.session =3D session
> +    out =3D open_output(raw, compression)
>      try:
> -        session.process_events()
> -        writer.finish()
> +        writer =3D PerfettoWriter(out)
> +        session =3D perf.session(perf.data(input_path), sample=3Dwriter.=
process_sample)
> +        writer.session =3D session
> +        try:
> +            session.process_events()
> +            writer.finish()
> +        finally:
> +            # Break the reference cycle through the bound method callbac=
k.
> +            writer.session =3D None
>      finally:
> -        # Break the reference cycle through the bound method callback.
> -        writer.session =3D None
> +        if out is not raw:
> +            # Flushes the compressor, without closing raw.
> +            out.close()
>      return writer.nr_samples, writer.nr_skipped

[Severity: Medium]
Does convert() need to flush raw before write_trace() calls os.replace()?

out.close() flushes the compressor and its stream trailer into raw's
userspace buffer, and the uncompressed path does not flush raw at all.
main() opens trace as a buffered stream that stays open across
write_trace() and open_in_ui().

While open_in_ui() blocks waiting for the browser to fetch the trace, up to
8 KiB of buffered data (including the gzip/zstd trailer, or the entire file
for small traces) remains unflushed, leaving args.output empty or truncated
on disk.

If flushing that buffered tail later fails with an OSError (for instance
when the filesystem runs out of space), os.replace() has already
overwritten any existing args.output and the error escapes uncaught.

Calling raw.flush() after out.close() on the normal return path of
convert() would ensure the trace is written and any OSError is caught
before os.replace() publishes args.output.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219030250.7414=
96-1-lalitmaganti@gmail.com?part=3D4
