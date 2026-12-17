Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550312;
	b=vWoM3z1NMZYVVEBtDcDYem8jnDbVO4vDZfedNsL8U6uLuXj2/dwl4FUyqnPJ0pRDzDv7
	 PUG4VfEMRXmAYgS6/G5yJZHDFMKoXdgH6TqWP7gXyBLh6+NMvv6lKm66Gw9wdzMBlO36r
	 DM1Nx7QNyd1+yg9e08SlSM9A5qS+/MsdVgcyjXCmWqbdHM/z/bXA6F7l8XSUikoIiV2ru
	 ZPV/oBjAhsP8gn+De9wmu1pTjO2nhkdmQIQrG/vqgVpIqi1bVhmWwrls94hiJQJkd5PMt
	 T5clg9Fs+2Fc3PIv0HfMyAzpy/aSV5yyVGDaOAoTImDa23mGGQnXpBOE07PPUKhFrjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550312;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DxmE8aXGMf0nIIsEzPG9VoXhoOAKpZtepVjRVT9L1FY=;
	b=nNze1dvGwmu3xKI6FSAj1bAstGghj0+DjCaAIPMfKHe5UP1vuv8r0PHZqTmEHNDWFuXO
	 5mf0/zjP8imvur1vqLXHUubJxgs+eGzgYqLTqg79ecfMSS2oLUdFtfSq5WwDcXnuoK3UR
	 eEinWERHmCUeamIPRLZIKNUOeZhp7Toq5tg4RVchnn04jm678y3wdMy8DEKaUV0TRG6BA
	 CcZjkar34JK4XwTGd1rJ10D2FNAfS6xcxFht5uxV2+ISKdjQkF/AXabAp0+jpYMVVLPLO
	 3sAr+0m7bYMZ1yPMd71E65Dm5qabORZCF7gBow0QHJrijLyAJipzm7Jh2ls6KYWvthw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XjR+l082;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91403606A31D
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 23:31:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XjR+l082
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29EC81F000DD;
	Thu, 17 Dec 2026 23:31:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797550312;
	bh=DxmE8aXGMf0nIIsEzPG9VoXhoOAKpZtepVjRVT9L1FY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XjR+l082f9gOho8dleKU5cypjcMXoxGDO4vjYcImPZW1nfGZRIuYNflzmieat1+cP
	 oot7w06Lac9XUf10d9dUAjTyFxERNBg4O1kI68upSImI+HBZQ8zCVvRzHenx58usjh
	 6ru81zSIHhRJ45Ns1jyt9h7ytteAS43pgTzi9cfBuWxtEnWl11Yafwou4kqM3xCmo+
	 Ad1M1ww31trGi7cC2dM22IpU5uIcHOSFMCod1xPD29Jj/PWHaiI1iYUwpX0be4hTk2
	 DwwgIgwkZTIclC5oUGs05ZaOJH9A1fR2p+KFFQ/IO9KlnuONIsSxqw2aymKcEn8c98
	 TpIFQI8JjCVZg==
Message-ID: <sashiko-outbox-276387@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 12/19] perf dso: Do not mark permanent error on
 EMFILE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261217231703.1736290-13-namhyung@kernel.org>
References: <20261217231703.1736290-1-namhyung@kernel.org>
 <20261217231703.1736290-13-namhyung@kernel.org>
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
Date: Thu, 17 Dec 2026 23:31:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf dso: struct dso_data_entry doc misstates lock for
  emfile_retries
--

commit 6d8645df42b7f7d6cfd5680120fcd5bd328b03ec
Author: Namhyung Kim <namhyung@kernel.org>

perf dso: Do not mark permanent error on EMFILE

This commit avoids marking DSO data status as a permanent error on -EMFILE
in try_to_open_dso(), bounding consecutive retries per entry via
emfile_retries.

> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index 261ebecb1136d..2c75698ebd8d0 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c
> @@ -523,12 +523,15 @@ void dso__set_module_info(struct dso *dso, struct k=
mod_path *m,
>  	dso__set_short_name(dso, strdup(m->name), true);
>  }
> =20
> +#define DSO_DATA_EMFILE_MAX_RETRIES	3
> +
>  /**
>   * struct dso_data_entry - Per-binary-type file descriptor and data cach=
e state
>   * @node: List node linking this entry into &struct dso_data.entries
>   * @cache: RB-tree root of cached data blocks (&struct dso_cache) for @t=
ype
>   * @type: Binary type of the backing file (e.g., executable, debuginfo, =
symtab)
>   * @fd: Open file descriptor for @type, or -1 if closed
> + * @emfile_retries: Consecutive -EMFILE open retry count for @type
>   * @file_size: Cached size in bytes of the backing file for @type, or 0 =
if unset
>   *
>   * Protected by &struct dso_data.lock.

[Severity: Low]
Is the locking comment for struct dso_data_entry accurate for
emfile_retries?

The kernel-doc states that the struct is protected by struct
dso_data.lock, but try_to_open_dso() reads and updates
entry->emfile_retries under dso__data_open_lock without holding
dso__data(dso)->lock.  It may be worth clarifying that fd and
emfile_retries are protected by dso__data_open_lock while node, cache,
and file_size are protected by struct dso_data.lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217231703.1736=
290-1-namhyung@kernel.org?part=3D12
