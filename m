Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597962;
	b=fWVH6VGPMlt07GTPR/6teHAeR4cNyW4bdXzl3HMkMXf+kXJ1le2mLHOjnfu7jyVPueCK
	 ooc7ujLZJkku0/sPA113jsDw2SgY/UBEL8KM9YhJQAms0w60iGFaEky31THvRQMQh6VOV
	 j48lN3hCNQoQvrcIJVRc5jim+584fFtzfI9cdllx8w2axgpjzfgB+1UtrclDow9Ye6dSM
	 GYgcu4s62n6pkFvJK+TnDF6pecxIjvNWSUg39obkK0MY4nHs1URhGMDCVM8FJSH5H48LQ
	 /z89drjEIfYtUTmQX+PRgXqlCSB45O6CvGCg45H3c3mtb7INsicZziv6JtMzmFlw9qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597962;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=g8Bat/fR0wsM7DYMY9z4d2spUXgHjQ5xyeLERqbeS7I=;
	b=YK2dHNGvPNMd5ZCt+8JfpTHA/RorH1Ch7O+762M434yXyf3zFcFeO30RGKkzVwUKMjAP
	 nQQ02oeeJPv9hX5zULLMOmvoqZiJ0g+HDY8NG1on/9r1XADaGDG/DyuFXVdsInzEC1gGn
	 Rbh6QBUZSc1QkMBLkp3/DRB9z4z/77Ww3UOBbRI4bH52OMxgEAEBv5jJ0MxPbBFLX8Edd
	 kViY8TixSNtyz4AysKoWnDV6sRENlc9L2RoqC0rt/4v3bcY7syZ81WS/QmcnhiUBXceOm
	 ka/I7R2M8X6cUQ4SwUqs9yIhd33SzC+ythzCqwaLj4qQPLW/9NnnxlGV7kgR4+Wtx5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLDXiuvW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA1E606A31F
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 22:59:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLDXiuvW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9414B1F0092B;
	Sun,  6 Dec 2026 22:59:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597962;
	bh=g8Bat/fR0wsM7DYMY9z4d2spUXgHjQ5xyeLERqbeS7I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QLDXiuvWQ4FpBX5sd/B6cCT5ssxttVgOP3cPDzjZHtJKn8hpiqxyF/SbC+xLCfyEo
	 SyORzcex+HSr1HjGRAtc0cQO//7xiMoZQLm9dcMrFi02Dn01T/b0Ojq2eW+9L+2N/x
	 xdJcxh+tqNEFlwoGkO0Y0DmiBTYx3wVejJqGAGycjexWYylXbqWwvwyhwNXYjtk2MN
	 6+46XGybk+m2m/90itJVsU5RXm67P6YHvPszhr38cwGt4ZlL4vn099ZIjWEP1ow8a9
	 vjz4ekJtJ/HTEKh1WwrZTEJUm34P5P7V/f4bxqGnM7uAPRWH8pPltFXrtOOLYNgdEt
	 edkD8LidIpvlg==
Message-ID: <sashiko-outbox-252987@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 09/21] perf dso: Pass binary type to
 dso__data_get_fd()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261206224731.3306351-10-namhyung@kernel.org>
References: <20261206224731.3306351-1-namhyung@kernel.org>
 <20261206224731.3306351-10-namhyung@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 22:59:22 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf dso: open_dso() can self-evict newly opened fd and
  poison error status
--

commit e5f88585c165c1391e49149c3568def98c4d24f0
Author: Namhyung Kim <namhyung@kernel.org>

perf dso: Pass binary type to dso__data_get_fd()

This commit adds an enum dso_binary_type parameter to dso__data_get_fd()
instead of inferring the type via dso__find_binary_type(), and updates
existing callers.

> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index 5796ee3a0bcfc..da2e818a34aa2 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c
> @@ -1089,8 +1089,19 @@ enum dso_data_status dso__data_status(struct dso *=
dso,
>  	return status;
>  }
> =20
> -static bool __dso__data_get_fd(struct dso *dso, struct machine *machine,
> -			       enum dso_binary_type type, int *fd)
> +/**
> + * dso__data_get_fd - Get dso's data file descriptor
> + * @dso: dso object
> + * @machine: machine object
> + * @type: binary type of DSO data file
> + * @fd: pointer to store file descriptor
> + *
> + * External interface to find dso's file for @type, open it and
> + * returns file descriptor.  It should be paired with
> + * dso__data_put_fd() if it returns true.
> + */
> +bool dso__data_get_fd(struct dso *dso, struct machine *machine,
> +		      enum dso_binary_type type, int *fd)
>  	__cond_acquires(true, &dso__data_open_lock)
>  {
>  	struct dso_data_entry *entry;

[Severity: Medium]
Can dso__data_get_fd() self-evict the fd it just opened and permanently
mark entry->status as DSO_DATA_STATUS_ERROR?

dso__data_get_fd() calls try_to_open_dso() -> open_dso(), which stores
entry->fd before calling check_data_close() and returns entry->fd:

tools/perf/util/dso.c:open_dso() {
	...
	if (fd >=3D 0) {
		entry->fd =3D fd;
		dso__list_add(dso);
		/*
		 * Check if we crossed the allowed number
		 * of opened DSOs and close one if needed.
		 */
		check_data_close();
		return entry->fd;
	}
	...
}

When dso is the sole entry on dso__data_open and dso__data_open_cnt
reaches fd_limit (such as opening multiple binary types on one dso under a
tight RLIMIT_NOFILE), check_data_close() -> close_first_dso() picks dso
itself and closes all entries in dso_data->entries, setting entry->fd to -1.

open_dso() then returns -1, so try_to_open_dso() stores
DSO_DATA_STATUS_ERROR in entry->status.  Both this call and every later
dso__data_get_fd() for that (dso, type) pair fail permanently even though
the file opened cleanly.

This regression was introduced in commit "perf dso: Maintain separate fd
and cache per binary type" and is exposed across multiple binary types per
dso here.  Calling check_data_close() before assigning entry->fd and
adding dso to dso__data_open would avoid closing the newly opened fd.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206224731.3306=
351-1-namhyung@kernel.org?part=3D9
