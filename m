Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550363;
	b=Mma8CTD0mS6QDVWmr8E6j0WPM3ltj6uRdh8O/2afFe88z3AwSdKXcSZYUFVyK917m88I
	 8JqllYOqDUwXr8PiZE+C4u4bsPFh/i5jYGQtEurGbz0idVe1zfosP0qTWk+FUWFB5jaR1
	 ybBEek3ZI+XqloXOVutF31trl4+/XDUyOR5x0BBLoTPX13cQ+2o899JzXp+/vDNVf+epH
	 2CZZ/LSW6UsYZ81zToFQjD+MZ/9KSkGkZ5IIEYaG/7+b2iw0wzCW4Q5//lGzeUQcIJraj
	 9RFpzb6E4HUXrFFnoAvh/+V7qtZyUbQvt/qGRvP4jEMYjiXkSuKBbi+oOXmG344iLRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550363;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KXywHMPxvBvbA4DnPaonh+YEz6a2lA5KxeydDIcABkc=;
	b=JTKHy2D/25Bw2/5xTochBnmpK0GC5DUQtV1Jtc1OqveZiWxJm9cGPZyIMJ11kc9fXcRR
	 /apTy1XdHMEcj57J6PZwnpLdARk7W7YADouh9U9qz9ywXLO3AUJGPrTXkOLotx2S7jSef
	 /SH95925duQSxW8HSpGk9pQAFUtOOIs6eJ5I4XBNqeP8jz+Okd/r3xIbZnHiHerlN+V9y
	 xFgSn1KK0li2dPyVjwsk72j8KdqhGUi1YUnOlLdhaINW247QUUq6fqLuP4Y77YbwrPGtA
	 d0lPlkfqmszDw+UcEpdwXgwyUPN1INKw1HJQQkUf7EdS/TB/9nrVv6HObk33Cx0ymnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kg/sQZjy";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDCAC60A2623
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 23:32:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kg/sQZjy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D39E1F01540;
	Thu, 17 Dec 2026 23:32:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797550363;
	bh=KXywHMPxvBvbA4DnPaonh+YEz6a2lA5KxeydDIcABkc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kg/sQZjy8yF17g/IyL4GOvNaFsD5f1Rs7URwRur9SFM52m2SonJTfp/z1ZmS9oLRk
	 O05uQSg9af+j+8Mhik9/KBdNlJZqbTnRd0+opingrEWS58fhbvR9UTZEo+v2sxWqpw
	 smFk3oSRHiUixXWKhQCxvF+EuT6hSXHf5lYgptMjxpSZMJRYoEC9YdV2SKthWX2BQd
	 jzA9M6V/RgKXjT0OkzR03LR4RmHLSX9kmImrmOHFu6tJtyddrYjakKH+W7PQfuSoXM
	 FYxxnFudTFEcvp4Yqwn2jwO3YZ7b2EpbLuby/yt/nFqB2NcKSDuTJ9mY0py/c8Xz20
	 dhxZAZfHv5pFA==
Message-ID: <sashiko-outbox-276389@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 13/19] perf dso: Order dso__lock() before
 dso__data_open_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261217231703.1736290-14-namhyung@kernel.org>
References: <20261217231703.1736290-1-namhyung@kernel.org>
 <20261217231703.1736290-14-namhyung@kernel.org>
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
Date: Thu, 17 Dec 2026 23:32:42 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf dso: early NOT_FOUND returns skip DSO_DATA_STATUS_ERROR
  recording
- [Low] perf dso: premature NOT_FOUND caching before close_first_dso()
  retry
--

commit 312506a09686ca23e5a3ed72dfcc3652aeff942c
Author: Namhyung Kim <namhyung@kernel.org>

perf dso: Order dso__lock() before dso__data_open_lock

This commit reorders dso__lock() before dso__data_open_lock in DSO data
opening and binary-type lookup paths, extracts try_to_open_dso_locked(),
tracks EMFILE retries for binary-type search, and adds early returns for
DSO_BINARY_TYPE__NOT_FOUND in DSO data accessors.

> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index 2c75698ebd8d0..3f385ad6b6caf 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c

[ ... ]

> @@ -1070,23 +995,40 @@ static int __dso__find_binary_type(struct dso *dso)
>  again:
>  	mutex_lock(dso__lock(dso));
>  	ret =3D dso__find_binary_type_locked(dso);
> +	if (ret !=3D -1) {
> +		RC_CHK_ACCESS(dso)->bintype_emfile_retries =3D 0;
> +		mutex_unlock(dso__lock(dso));
> +		return ret;
> +	}
> +	if (RC_CHK_ACCESS(dso)->bintype_emfile_retries >=3D FIND_MAX_RETRY) {
> +		dso__set_binary_type(dso, DSO_BINARY_TYPE__NOT_FOUND);
> +		dso__set_bintype_searched(dso);
> +		mutex_unlock(dso__lock(dso));
> +		return DSO_BINARY_TYPE__NOT_FOUND;
> +	}
>  	mutex_unlock(dso__lock(dso));
> =20
> -	if (ret =3D=3D -1 && retry++ < FIND_MAX_RETRY) {
> +	if (retry++ < FIND_MAX_RETRY) {
> +		mutex_lock(&dso__data_open_lock);
>  		if (dso__data_open_cnt) {
>  			close_first_dso();
> +			mutex_unlock(&dso__data_open_lock);
>  			goto again;
>  		}
> +		mutex_unlock(&dso__data_open_lock);
>  	}
> =20
> -	if (ret =3D=3D -1) {
> -		mutex_lock(dso__lock(dso));
> -		if (!dso__bintype_searched(dso) &&
> -		    dso__binary_type(dso) =3D=3D DSO_BINARY_TYPE__NOT_FOUND)
> +	mutex_lock(dso__lock(dso));
> +	if (!dso__bintype_searched(dso)) {
> +		if (RC_CHK_ACCESS(dso)->bintype_emfile_retries < FIND_MAX_RETRY) {
> +			RC_CHK_ACCESS(dso)->bintype_emfile_retries++;
> +		} else {
> +			dso__set_binary_type(dso, DSO_BINARY_TYPE__NOT_FOUND);
>  			dso__set_bintype_searched(dso);
> -		ret =3D dso__binary_type(dso);
> -		mutex_unlock(dso__lock(dso));
> +		}
>  	}
> +	ret =3D dso__binary_type(dso);
> +	mutex_unlock(dso__lock(dso));
> =20
>  	return ret;
>  }

[Severity: Low]
Does the early bintype_emfile_retries >=3D FIND_MAX_RETRY check skip the
close_first_dso() retry loop on the final attempt?

After three prior EMFILE failures, bintype_emfile_retries reaches
FIND_MAX_RETRY.  On the next call, a -1 from dso__find_binary_type_locked()
immediately latches DSO_BINARY_TYPE__NOT_FOUND and bintype_searched before
the close_first_dso() loop can evict a cached DSO fd.

The post-loop else branch already latches DSO_BINARY_TYPE__NOT_FOUND once
retries are exhausted, so removing this early check lets the final attempt
evict cached fds first.

[ ... ]

> @@ -1196,7 +1211,8 @@ bool dso__data_get_fd(struct dso *dso, struct machi=
ne *machine,
>  	struct dso_data_entry *entry;
> =20
>  	*fd =3D -1;
> -	if (dso__data_status(dso, type) =3D=3D DSO_DATA_STATUS_ERROR)
> +	if (type =3D=3D DSO_BINARY_TYPE__NOT_FOUND ||
> +	    dso__data_status(dso, type) =3D=3D DSO_DATA_STATUS_ERROR)
>  		return false;
> =20
>  	mutex_lock(&dso__data_open_lock);

[Severity: Medium]
Do these early returns on DSO_BINARY_TYPE__NOT_FOUND (here and in
__dso__data_file_size() and data_read_write_offset()) prevent
DSO_DATA_STATUS_ERROR from ever being recorded for missing DSOs?

Previously, those calls fell through to try_to_open_dso() and
set_open_status(), which marked DSO_BINARY_TYPE__NOT_FOUND with
DSO_DATA_STATUS_ERROR.  With the early returns, nothing sets the
status_error bit, so dso__data_status() stays DSO_DATA_STATUS_UNKNOWN.

This breaks callers that check dso__data_status() for
DSO_DATA_STATUS_ERROR on missing DSOs, such as intel_pt_walk_next_insn(),
which then stops returning -ENOENT to suppress repeated
INTEL_PT_ERR_NOINSN errors during Intel PT decoding.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217231703.1736=
290-1-namhyung@kernel.org?part=3D13
