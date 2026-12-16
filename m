Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414507;
	b=PQsfEqmODr+QbjfA0tcbAriifOwoeWYWEUxej/vYLP02rC9ZMfnvn+e67v62XgtRU3E1
	 0Sk+YKUpdAliRaHJuHFQJIdQAJJ4xF4jnXLqIFKCsL46eXPUdsjbNr5DjVL8bHmQd6m5s
	 s86DSmi4TQfpgqvUXdROkefEDIrO4LsNhcv1mow2KwgxcYNwNESott3cwzrpwZ9oEyPfe
	 XpbIc0zmd/8fEEwoJqxALeSYIYybnzz6t9M9gt8IUa6DCE2YyC8472WrQDEZTb2sk4Zyo
	 VaxQeE5lV5vst5eCtAXj8gvLOgmGIbUUrSopsnkDYnNUINGPxzdBxesdLbLLBiNlOcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414507;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NUqKviLOsCRBVBuAZydndsuxN1DiYEXi3X3q46N6x+I=;
	b=DgYU9qSnMs+OzGtQqVcg4JysNBsAUwtE8lLiwrw0jw/jz54z0SEAgwm5GoM+NfzqmgVp
	 994LZbrO5+NodVLwmtHBPAnVPc1tiIw0M6GQXKWKHb6qXN33AVIRptOhbLggxVe2sAukO
	 kSa4iM/Y4k2qJbcDA3hP91VQpWhE/Cbn9HTBKnFmPBowUTdzzn7UYKyr/NQTfCv7oELZj
	 dInHi9e7zRTGmhlEp0hM/S/gVdRvA9fkJupNE6ucgXMJLnkKxoL7x3IgJeuJWWUq5IQLO
	 /XIeOmMXq1KeAIW2bQ/NqDL9NMhZRoazRVb7r6Exp4dfUQYZBl4VpYQRkNjCD0lw3rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRcmcTrg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AAAB606A31F
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 09:48:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRcmcTrg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFF1E1F00936;
	Wed, 16 Dec 2026 09:48:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797414506;
	bh=NUqKviLOsCRBVBuAZydndsuxN1DiYEXi3X3q46N6x+I=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=YRcmcTrgHb5rFg40ALs49H/koJ4vurMlKaA/pMTfBBq7YqjlGVMJjfL5D3HWlxl2N
	 fHYlsff6STVvOD9r+P3w0RHWKgarKnxh2H/pF0Kx3vDG60LiXXCeGwt3gNng6v9dAg
	 y3O+rST+6HdNdcAsqgZ/8OiLXMtP7sPbaraaL+N4ca5BZAwTNEXoRYQKgxkhAtuT8J
	 XnnvcsFN9Fkrc5jWhidNwAU46THgJI2u38LIjIYd+0o4nxtH4pXvpUqYrbX6FoSrRH
	 R5iu1b+E5awVUzcuuXkIHSYEuazXHOI4RbxOqqTkxjEGsTXDTPotbvc4PUyjrh/5gm
	 GMgMuZ+zTbrdQ==
Message-ID: <sashiko-outbox-272666@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] perf session: Unmap remaining file mappings on
 reader exit
Reply-To: sashiko-reviews@lists.linux.dev
To: dong.hd <sakamotopika@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261216092527.2578238-2-sakamotopika@gmail.com>
References: <20261216092527.2578238-1-sakamotopika@gmail.com>
 <20261216092527.2578238-2-sakamotopika@gmail.com>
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
Date: Wed, 16 Dec 2026 09:48:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf: reader__exit() unmaps buffer data left in s390-cpumsf
  queues
--

commit 2b6ab90459038b407eb86e35919f362ef7a0599c
Author: dong.hd <sakamotopika@gmail.com>

perf session: Unmap remaining file mappings on reader exit

This commit replaces reader__release_decomp() with reader__exit() to
unmap remaining reader file mappings after event processing, and clears
the session's cached single-mmap fields before unmapping.

> diff --git a/tools/perf/util/session.c b/tools/perf/util/session.c
> index 56a5e57ec512f..59b00db86da35 100644
> --- a/tools/perf/util/session.c
> +++ b/tools/perf/util/session.c
> @@ -3514,11 +3514,24 @@ reader__init(struct reader *rd, bool *one_mmap)
>  	return 0;
>  }
> =20
> -static void
> -reader__release_decomp(struct reader *rd)
> +static void reader__exit(struct reader *rd)
>  {
> +	size_t i;
> +
>  	perf_decomp__release_events(rd->decomp_data.decomp);
>  	zstd_fini(&rd->zstd_data);
> +	for (i =3D 0; i < ARRAY_SIZE(rd->mmaps); i++) {
> +		if (rd->mmaps[i])
> +			munmap(rd->mmaps[i], rd->mmap_size);
> +	}
> +}

[ ... ]

> @@ -3730,8 +3743,8 @@ static int __perf_session__process_events(struct pe=
rf_session *session)
>  	 */
>  	ordered_events__reinit(&session->ordered_events);
>  	auxtrace__free_events(session);
> -	reader__release_decomp(&rd);
> -	session->one_mmap =3D false;
> +	perf_session__clear_mmap(session);
> +	reader__exit(&rd);
>  	return err;
>  }

[Severity: Low]
Can reader__exit() leave dangling buffer->data pointers in s390-cpumsf
auxtrace queues?

When session->one_mmap is set, auxtrace_queues__add_buffer() stores a
direct pointer into rd->mmaps[0] in buffer->data.  Unlike other
queue-based auxtrace backends, s390_cpumsf_free_events() is a no-op, so
queued buffers keep pointing into the mapping after reader__exit().

If perf_session__process_events() runs again on the same session (via
pyrf_session__find_thread_events()) before PERF_RECORD_AUXTRACE_INFO is
seen again, s390_cpumsf_run_decoder() reuses the non-NULL buffer->data
and causes a use-after-unmap in s390_cpumsf_validate().

Freeing sf->heap and sf->queues (and clearing sf->data_queued) in
s390_cpumsf_free_events() would match the other auxtrace backends.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216092527.2578=
238-1-sakamotopika@gmail.com?part=3D1
