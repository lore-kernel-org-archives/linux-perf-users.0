Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797235253;
	b=MuNhSxL4valPPFQSulINrD8aZ3nbezEbvtp3PnVxMo2RoKyYIBZ1yJL4NVj0Qi8b/vir
	 4cMN8Nk2kNWskZ/xGUgAkz9PHS9nm8IG+2r57bvQY6GPWZVFobCN2YbKR20i29x1ty4nl
	 BRLZYoVLKUTZ02LLmJo+errIZr2NONsljxFTDYDLkMS20pYUlmuokAv5zxF/AsWDj7Noc
	 Qq8zYZGEDfTbLiwK4gk9JOWBxWKQNVkX79lCHW+Om0PsWM/8zGyHabAcJtrSjYLj8xZMC
	 /Fh6KGam3yXCANVP3mu6ygoV1L7y0Y+0Lhka6vRwLsVr/wuUmw61nVOHzz4awtUMIug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235253;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ddwC/xH8aSSua5wNVDzCMCuIhNQu/pMmnexEYQFG1+c=;
	b=4f4D1R8QgC781+zNe/25tLvDsZggvj6xUL2Qyig4iEvRQskdf2ORum3pJ3fh4pWM60/r
	 +PnaoSZB6ZS5qMzzT6BcfXWBjf2CYLGIg3CaQ9aaF+kuMfTMpWceYYzr0ZBkqLrNT1ZlJ
	 ZA3OBgi3816M7LZMDP6x2fD8UmyjzfN7XAeoBBe/LRj/eroZcWKS5cWhAOUwR1xFjdYWb
	 UYP1vq5Rh27RJfJ7p1RQ8R2m60dMf3qdSkh9Z0klqKzYvvW+FYBBH2axAkQfIjElWmE6H
	 OeP/DILHY6cQQ/cvNMSM9lT3+/NdQHfreuueNQdaEroctUOPnn1NdyNIh93p1kHHg/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gS/0p1Hx";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79331606A32F
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 08:00:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gS/0p1Hx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0409B1F00936;
	Mon, 14 Dec 2026 08:00:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797235253;
	bh=ddwC/xH8aSSua5wNVDzCMCuIhNQu/pMmnexEYQFG1+c=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=gS/0p1HxiMf2uxZuplUAACu7gZ7gZIS/MlW4Hi0jaqMYY0/Lr6eL9s4HFmo3wmmUZ
	 AUBtwR4jcWKySEYObKrJpdsKPvZNKMQPWa90D20VwE4mUKqDT7jJ/lV1Y/c489tELI
	 HGb4ww8L9eUHVOp6Gmj8Vm6T5wwzMwJP5DV1eOyQdpzACHRZXAV2kLJLmrW/mk8tEm
	 LYje6sEGMuDjhTPK+25Q3at9rBdZNGJPFzubvXIMvcsMxyOjfSJ0fR8kktD1CUIakK
	 1GRD9evsxCe17rF+D98GJ4KNTBU5S8QbIDQG/Tb9Kyb2WvKTKve2hQswjvrBHcH9Vr
	 uyx8en4VXIblA==
Message-ID: <sashiko-outbox-268052@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] perf tests: Cover session reader mmap cleanup
Reply-To: sashiko-reviews@lists.linux.dev
To: dong.hd <sakamotopika@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261214074734.3343156-3-dong.hd@alibaba-inc.com>
References: <20261214074734.3343156-1-dong.hd@alibaba-inc.com>
 <20261214074734.3343156-3-dong.hd@alibaba-inc.com>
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
Date: Mon, 14 Dec 2026 08:00:52 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] perf tests: missing Signed-off-by trailer in commit message
- [Medium] perf tests: files_are_mapped() dev:ino check fails on Btrfs
  and OverlayFS
- [Low] perf tests: write_test_data() writes empty evlist causing UB on
  open
--

commit 5feed4ccaed36442d893c9b1a28311017ef92a82
Author: dong.hd <sakamotopika@gmail.com>

> perf tests: Cover session reader mmap cleanup
>
> Generate a regular perf.data file and a version 1 directory with two
> data shards. Check /proc/self/maps after a successful scan and an
> injected event callback error, before deleting the session. Match
> mappings against the input files' device and inode numbers so the test
> works even when /tmp is a symlink.
>
> In a Linux 6.6.74 QEMU guest, all four subtests reported leftover
> mappings with the fix reverted and passed with the fix applied. Both
> runs also gave the same results with /tmp symlinked to /scratch.

[Severity: High]
This commit is missing a Signed-off-by trailer.

[ ... ]

> diff --git a/tools/perf/tests/session-mmap.c b/tools/perf/tests/session-m=
map.c
> new file mode 100644
> index 0000000000000..0477bea168bd5
> --- /dev/null
> +++ b/tools/perf/tests/session-mmap.c
> @@ -0,0 +1,184 @@

[ ... ]

> +static int write_test_data(const char *path, bool dir)
> +{

[ ... ]

> +	evlist =3D evlist__new();
> +	if (!evlist)
> +		goto out;
> +	session->evlist =3D evlist;

[Severity: Low]
Does writing a perf.data header with an empty evlist cause undefined
behavior when read_test_data() opens it?

With zero attributes, perf_session__new() leaves session->evlist empty,
and evlist__valid_read_format() and evlist__id_hdr_size() call
evlist__first() without checking evlist__empty().  That reads struct
perf_evlist memory as struct evsel on every run.

Using evlist__new_dummy() would populate a valid attribute.

[ ... ]

> +static int files_are_mapped(struct perf_data *data)
> +{

[ ... ]

> +	if (fstat(perf_data__fd(data), &files[0]))
> +		return -errno;
> +	for (i =3D 0; i < data->dir.nr; i++) {
> +		if (fstat(perf_data_file__fd(&data->dir.files[i]), &files[i + 1]))
> +			return -errno;
> +	}

[ ... ]

> +		for (i =3D 0; i <=3D data->dir.nr; i++) {
> +			if (ino =3D=3D (uintmax_t)files[i].st_ino &&
> +			    maj =3D=3D major(files[i].st_dev) && min =3D=3D minor(files[i].st=
_dev)) {
> +				ret =3D 1;
> +				goto out;
> +			}
> +		}

[Severity: Medium]
Can files_are_mapped() match a mapped file when /tmp is on Btrfs or
non-samefs OverlayFS?

show_map_vma() prints inode->i_sb->s_dev in /proc/self/maps, whereas
fstat() returns root->anon_dev on Btrfs (via btrfs_getattr()) and
pseudo_dev on non-samefs OverlayFS without xino.

Because read_test_data() only checks mapped =3D=3D 0 after processing and
never verifies positive detection while a file is mapped, all four
subtests silently pass even when mappings leak.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214074734.3343=
156-1-dong.hd@alibaba-inc.com?part=3D2
