Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963355;
	b=gJi97lX149Co86pee2bOaa8uVu9W3TNh/7+T/eo2A6UkZgpEBalgK6HHcsavQbKudOz0
	 m/C+LlQJaOnJ9964/Sjl6kNPNlDlo0cUNR9Jx34oV7ur7yeOplI9e2k/4Y8pShOI36VtB
	 7Jy7B+4CMA6KFIQrOUQr+4na5EKR677G1PHYI7cwB/sID6PSG7Eq0rOhWywA8ICwUo37T
	 jOcHPzhVC53c4o0AZKX/ZSMPzO8UjadeHVQ9ZffJCjcr+5l7dZfJYc6ddgftIyjK6xTcj
	 +Y3nFLXhQLyc3g/ENcJWIb8+71gJH58kZm0UVRIWpUXV5cdsVLCDzOezKqgSVc9RCsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963355;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=s63oHxwXxBUNVmgtOUS5LI6fbNbb4ENj9UzyUQtSU+s=;
	b=FARoq4W1pDpPqXkx/+1roRWUy9cAtPhBwruYVirw93yj6Pprl8Co1tl4ONGFqHTHRlwC
	 5jfaMXHn0+1tcVwW0Fm32jK5w4FYPzUixLOSxiJrqwapsBlN4pRNeILTO7EsdiXq75aMb
	 KS5+GmWoOIcuv8em8spdZ69AxqUCn8K9D+zfi7yA4hRt0FE7zqKXsO3tKPpLyrau9/ZUc
	 /DsGBrWdghIeL8u7zX9n8JEP13L3Kg66kBtxW7Ld9SoihPpHVpBaJgdVbSYQ7WrLZu2/3
	 8Kfg728acEQ73XAH8daoSQpdVygPK/SCV4DYqaW2VIY+robcUwsqNSDzlZ5/613jRgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VSPTDzrY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D4F6606A31A
	for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 18:15:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VSPTDzrY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 174281F000D9;
	Tue, 22 Dec 2026 18:15:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797963355;
	bh=s63oHxwXxBUNVmgtOUS5LI6fbNbb4ENj9UzyUQtSU+s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VSPTDzrY8yhnUWEl8mJ0cQeszSnywhgzwTvMntdu/yhR18EoWAVRdbc8HY9RINrsm
	 y2n/6R06OCkjy373fGFc2XPNjPXvS+CGuNJR67S/ojyr5AQJ/vwfn5CcLaVR+KdKRR
	 Q+GDoX9WJQKGr5U6Zf9gWqYw5ozhSFt2EltpRWmSjcXTxxXgJi2vwEIPNq9160mtua
	 FjiCibB6CNilKv8h7e4cwXpK8xLeEIynLhJ9Feow1Eud/clVRcnVbWirKC16lECMH3
	 M/dsx5UTMyU2YXRmpV303EUjbbu5QJ+hZDEzlzoURWGqY6LxOveIPkCWbRkUaATV1n
	 bCYvMhQ1fCGGw==
Message-ID: <sashiko-outbox-284791@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/6] perf dso: Look for debug info in perf's build-id
 cache
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dhruva Gole" <goledhruva@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <3931478d-42a4-4bed-b576-f535893b0a22@gmail.com>
References: <0c816fbe-c29a-4874-a097-a1bb242e4836@gmail.com>
 <3931478d-42a4-4bed-b576-f535893b0a22@gmail.com>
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
Date: Tue, 22 Dec 2026 18:15:54 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf dso: dso__find_dbginfo_type() resolves host build-id
  cache in target mountns
- [Low] perf: dso__find_dbginfo_type() rewrites host build-id cache into
  chroot
--

commit 0ca9548411adaa45eb102828984ad999e24fdb6e
Author: Dhruva Gole <goledhruva@gmail.com>

perf dso: Look for debug info in perf's build-id cache

This commit adds DSO_BINARY_TYPE__BUILD_ID_CACHE_DEBUGINFO and
DSO_BINARY_TYPE__BUILD_ID_CACHE to dbginfo_types[] in
dso__find_dbginfo_type() so debug info lookups also search perf's
build-id cache.

> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index ce98613868e7d..6ee3d88f58949 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c
> @@ -2221,11 +2221,13 @@ void dso__set_symsrc_filename(struct dso *dso, ch=
ar *val)
>  void dso__find_dbginfo_type(struct dso *dso)
>  {
>  	static const enum dso_binary_type dbginfo_types[] =3D {
> +		DSO_BINARY_TYPE__BUILD_ID_CACHE_DEBUGINFO,
>  		DSO_BINARY_TYPE__FEDORA_DEBUGINFO,
>  		DSO_BINARY_TYPE__UBUNTU_DEBUGINFO,
>  		DSO_BINARY_TYPE__MIXEDUP_UBUNTU_DEBUGINFO,
>  		DSO_BINARY_TYPE__OPENEMBEDDED_DEBUGINFO,
>  		DSO_BINARY_TYPE__BUILDID_DEBUGINFO,
> +		DSO_BINARY_TYPE__BUILD_ID_CACHE,
>  		DSO_BINARY_TYPE__SYSTEM_PATH_DSO,
>  		DSO_BINARY_TYPE__DEBUGLINK,
>  		DSO_BINARY_TYPE__NOT_FOUND,

[Severity: Medium]
Can dso__find_dbginfo_type() now probe the host build-id cache inside a
target process's mount namespace?

When perf probe runs with --target-ns, open_debuginfo() enters the
target mount namespace before calling debuginfo__from_path() ->
debuginfo__new() -> dso__find_dbginfo_type().  Unlike dso__load() and
open_dso(), nothing exits the target mount namespace for these types.

Because DSO_BINARY_TYPE__BUILD_ID_CACHE_DEBUGINFO is tried first, perf
probe misses the host cache and a container that can write to the host
buildid_dir path inside its mount namespace can shadow /usr/lib/debug
and feed untrusted DWARF to root's libdw parser.

[Severity: Low]
Will a host build-id cache miss cause dso__get_filename() to rewrite the
host cache path into a profiled process's chroot?

When dso__get_filename() gets ENOENT and dso__nsinfo(dso) is non-NULL,
it unconditionally calls dso__filename_with_chroot() without excluding
DSO_BINARY_TYPE__BUILD_ID_CACHE or
DSO_BINARY_TYPE__BUILD_ID_CACHE_DEBUGINFO.

That rewrites the host buildid_dir path into
<chroot>/<buildid_dir>/.build-id/.../debug before any /usr/lib/debug
location is tried.  A chrooted process with write access to that path
can shadow host debuginfo and feed chroot-controlled DWARF into perf.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/0c816fbe-c29a-4874-=
a097-a1bb242e4836@gmail.com?part=3D1
