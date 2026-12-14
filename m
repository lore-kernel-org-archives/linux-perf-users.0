Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797207118;
	b=T1hoUemkuxZcEh2LOh85coH5vUC7O68ZtmW1hC65MdNR+5KHcCR6q2Bu4jEtg2txMvD3
	 HUilMt9ARYRMj52cHg8VDRiRLKXwDb/dTqikaGKU9kFXkULF/WxRdyXzlGf3Dve5VIX3k
	 p01xNG/hhReCGUfNOXRXD3/k7Vpc42F6mZX8IWrV8rb5HMORcvwTClBp2mC5t3oPxlv+F
	 arJpJzSmkZcqsRTz9msjxJaNR+RT5KZJE3zetVKcahKK7eSLwG6CcAonwFrJ/m1rOwhTa
	 2YIkEle/nu1Wa+jQj5cVeU2UAz5d+CUd6SZreYMuKYlQtE9RFNrzlziTo/CoJ7S2Lzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797207118;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PFcQSELYQIVjfQZEtNsNXKlXjfNJLl34c3QkEdznSqI=;
	b=tKfqpyVOcmAdW8xA2Nfr2+9ZRsYxeuQy3QAa9aJLJaUN5gAosUCybAYUvTw2Mp4YJIDu
	 Yk7aKO6P4MMGaUBkZVb7i9U/Ap/rFez4bFKYRoRscr5cXML20DtU3NpYyEDk9PPj5IL+U
	 NQ/c/hqUv3kwIGEn30tWFTzPTDLe5TTwDEBfJwOc+YoX3BK0ZnL5SvEbK0BMAxXNbj08a
	 dpcLnq3lPRknbIzaAPG6DVyJZUiTny8FkS0Gl6GBX+2n7aHq6RmUXE3tIar35lg7kwmpI
	 3dOvgWY/Th5I5SWHWLEawcyshomoGAEsUX7OX4yGoUDnOAhfuz+8n8WujPTM3UzVzzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d90rrB8B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48417606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 00:11:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d90rrB8B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EB4C1F01563;
	Mon, 14 Dec 2026 00:11:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797207118;
	bh=PFcQSELYQIVjfQZEtNsNXKlXjfNJLl34c3QkEdznSqI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d90rrB8Bu98gWqHCYPSINrYlIPx49ghJ1csqnqgGqc06/L+x6XRw9PkKskQe79vvI
	 +61HjL9zglmay7Fq7ClQlBgf7IFS2OaeBLGLIrcb1acsodnmbc1a9R3JikmozwenNp
	 P2ATRZat1TN7KxBvowOhLNqACb2+ehiErOXEYDsbDsLWBe7nEmwrmgLkDvX1RkK9LR
	 b3wpxdPjh/xuhm3BnySE58nkWIHiaksJocqRCLqzP90VWQjyxt8DDqNvvyWpUIOxli
	 7zvQ1z4Vzua0mbloZV+7HqnY6G72IxIf567CwJ8vcqdU5OM8enphpIedam4zphDXXl
	 nM8KRFs59mIDg==
Message-ID: <sashiko-outbox-267488@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 09/26] perf dso: Add dso__data_is_open() helper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214000421.407395-10-namhyung@kernel.org>
References: <20261214000421.407395-1-namhyung@kernel.org>
 <20261214000421.407395-10-namhyung@kernel.org>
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
Date: Mon, 14 Dec 2026 00:11:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf: dso__data_is_open() omits
  __must_not_hold(&dso__data_open_lock)
--

commit ceb4a25c422c6de46a24a15491fbc017db0ef3b1
Author: Namhyung Kim <namhyung@kernel.org>

perf dso: Add dso__data_is_open() helper

This commit adds the dso__data_is_open() helper taking enum dso_binary_type
and updates tests/dso-data.c to call it instead of checking
dso__data(dso)->fd directly.

> diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
> index d6feeedb2df59..562f0e849463a 100644
> --- a/tools/perf/util/dso.h
> +++ b/tools/perf/util/dso.h
> @@ -939,6 +939,7 @@ void dso__set_module_info(struct dso *dso, struct kmo=
d_path *m,
>   *
>   * TODO
>  */
> +bool dso__data_is_open(struct dso *dso, enum dso_binary_type type);
>  bool dso__data_get_fd(struct dso *dso, struct machine *machine, int *fd)
>  	__cond_acquires(true, &dso__data_open_lock);
>  void dso__data_put_fd(struct dso *dso) __releases(&dso__data_open_lock);

[Severity: Low]
Should dso__data_is_open() be annotated with
__must_not_hold(&dso__data_open_lock)?

dso__data_is_open() unconditionally locks dso__data_open_lock, just like
dso__data_close() right below it.  Without the annotation, -Wthread-safety
will not catch a self-deadlock if a caller invokes dso__data_is_open()
between dso__data_get_fd() and dso__data_put_fd().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214000421.4073=
95-1-namhyung@kernel.org?part=3D9
