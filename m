Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797738540;
	b=LflcL6WkCK/AhyJWGpOIfU/U3Jj3NmHSsL8inJfVE7RZQR8ZxTGeNhiO4FMeju8W5b4I
	 +kMcMptRF25R8wUeu0PlerYgSIbAV4FDGxMBkYbc+IJKbA0p3WmbTdi8ouIh7+GCKlOx3
	 Wy50LJ4Vw9nNelavHrGquWjE/Y+3krWQUBlKthDi5pN6X0WdvBJ6elG3ET+TbxYMqyb3n
	 rMQN5am51RGLPwzjIpqCT7VYSY7YSTLg/rmWnH8zopzgASWHDDyMflQ4gD1saqvC50cqM
	 ED9/BXeM3R4KgD1P3Lu8rVZaVaczisrt3l0QSGknglixBYVMUXSw9Hj4mdMLh24MPYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797738540;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YzLvpZ2/rGPovMKbZsVDbxKxrzDsv+9wsTzlMdWGXtQ=;
	b=t6P0IgRg9/pzkVShBwqwc7lfLadOMmfQhmP+mspR0e5MCctie+AOtgMKv2OJzw61gyIh
	 0nR1n0JYegBOWnY85eU7yfCYebcHt5dJO8H2z9TA1h0ZpTIDIYfwGUtpgr3CwuCv9kwzr
	 2e2Ss06NdQlSMTjOlJGExsoMDfXJFx43jzGYyua4rka7JZ1Uh22ad1V8fUfF95BxS4b+J
	 NXjhfG3J7Ynm/kEPuJB5Zes+SFAMDezcOQFcJvk/vvYk5hZmgvFi2niU/2UVhQ1njC5hb
	 6FSjkNF+0/vChkA8+CJMJD/VXAZA1X/Vf0koeGyNrWEnL3eTPeXaxNzSZw96Bv8oSDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5Hc0GZV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31099606A31A
	for <linux-perf-users@vger.kernel.org>; Sun, 20 Dec 2026 03:48:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5Hc0GZV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A0411F000D9;
	Sun, 20 Dec 2026 03:48:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797738539;
	bh=YzLvpZ2/rGPovMKbZsVDbxKxrzDsv+9wsTzlMdWGXtQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S5Hc0GZVoL0eS4iR0Icd00P/PO9ZAyjS5YnIADlMoiy/ZB2mHzaZZgGl/xV/G3fhS
	 ljJsOxj8bdoeVWRaiWKnxhNrCYgLLEfcvZATU+J29e4hmEHIttE6XLYsPAN/sB6QXm
	 AAR58qBgmb3U1wkGyY3bFl0LC5zu1zoousUipq3jyd9kkIfnbt7ZHOPlfXPTaNcgkB
	 2YiO03/N6VjzKhEuDLcdtfG5aan/NXaFQ74FRXFPon0QBeOv7Y7DoP0zYLDufxp3Q+
	 2AmlX41vJG0YIC1MIE+LOAKLJ/c19rXyCsSVU3/GTV6n3DEYtO4J3PVi2WvC8SuKzu
	 FEPUnWKKxxhHQ==
Message-ID: <sashiko-outbox-280091@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/5] perf util: Add minimal protobuf wire writer for
 pprof
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alireza Haghdoost" <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261219-perf-data-pprof-v1-1-c5c33b07f64d@uber.com>
References: <20261219-perf-data-pprof-v1-0-c5c33b07f64d@uber.com>
 <20261219-perf-data-pprof-v1-1-c5c33b07f64d@uber.com>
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
Date: Sun, 20 Dec 2026 03:48:59 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] perf util: non-thread-safe strerror() used in pprof_gz_open()
- [Low] perf util: per-call alloc and copy in
  pprof_buf__write_packed_uint64()
--

commit 7e4b0fd4c26fb144ca3343f381c4583061bdfddc
Author: Alireza Haghdoost <haghdoost@uber.com>

perf util: Add minimal protobuf wire writer for pprof

This commit adds a self-contained protobuf3 wire writer and streaming
zlib gzip helper in tools/perf/util/pprof-proto.{h,c} for exporting
pprof profiles.

> diff --git a/tools/perf/util/pprof-proto.c b/tools/perf/util/pprof-proto.c
> new file mode 100644
> index 0000000000000..2d7d4df17c0a0
> --- /dev/null
> +++ b/tools/perf/util/pprof-proto.c
> @@ -0,0 +1,229 @@

[ ... ]

> +int pprof_buf__write_packed_uint64(struct pprof_buf *buf, u32 field,
> +				   const u64 *vals, size_t count)
> +{
> +	struct pprof_buf tmp;
> +	size_t i;
> +	int ret;
> +
> +	if (!count)
> +		return buf->err;
> +
> +	pprof_buf__init(&tmp);
> +	for (i =3D 0; i < count && !tmp.err; i++)
> +		pprof_buf__write_varint(&tmp, vals[i]);
> +	ret =3D pprof_buf__write_submsg(buf, field, &tmp);
> +	pprof_buf__exit(&tmp);
> +	return ret;
> +}

[Severity: Low]
Can pprof_buf__write_packed_uint64() avoid allocating, copying, and
freeing a temporary buffer on every call?

Each non-empty call runs realloc(), encodes all count varints into tmp,
copies tmp.data into buf via pprof_buf__write_submsg(), and frees tmp,
even when buf->err is already set.  For callers that reuse a pprof_buf
across samples with pprof_buf__reset(), this adds per-sample heap churn.

Checking buf->err up front, summing the varint byte lengths over vals,
and writing the tag, length, and varints directly into buf avoids the
temporary allocation and copy.

[ ... ]

> +#ifdef HAVE_ZLIB_SUPPORT
> +int pprof_gz_open(struct pprof_gz_writer *w, const char *path, bool forc=
e)
> +{
> +	int fd, saved_errno;
> +
> +	memset(w, 0, sizeof(*w));
> +
> +	if (!strcmp(path, "-")) {
> +		fd =3D dup(STDOUT_FILENO);
> +		if (fd < 0) {
> +			saved_errno =3D errno;
> +			pr_err("Failed to duplicate stdout: %s\n",
> +			       strerror(saved_errno));
> +			return -saved_errno;
> +		}
> +	} else {
> +		fd =3D open(path, O_CREAT | O_WRONLY | (force ? O_TRUNC : O_EXCL), 066=
6);
> +		if (fd < 0) {
> +			saved_errno =3D errno;
> +			if (saved_errno =3D=3D EEXIST)
> +				pr_err("Output file exists. Use --force to overwrite it.\n");
> +			else
> +				pr_err("Error opening '%s': %s\n", path,
> +				       strerror(saved_errno));
> +			return -saved_errno;
> +		}
> +	}

[Severity: Low]
Should pprof_gz_open() avoid non-thread-safe strerror() on the dup() and
open() error paths?

pprof-proto.o is linked into shared libperf-util, where strerror() was
removed in commit bac74dcbd48b ("perf tools: Switch printf("...%s",
strerror(errno)) to printf("...%m")") because its static buffer can race
across threads.

Using str_error_r(saved_errno, sbuf, sizeof(sbuf)) with STRERR_BUFSIZE
(already available via debug.h) keeps the helper thread-safe while
preserving saved_errno across pr_err().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-perf-data-=
pprof-v1-0-c5c33b07f64d@uber.com?part=3D1
