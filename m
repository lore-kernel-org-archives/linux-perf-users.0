Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482275;
	b=Oihd8L8JvDLILIMLIsAQuiCIH7ozooz8aS7V9GwHwCbXXNlLhCSI8uADphSLVyeKm0/e
	 e0CGbvgXd/30Tu8PkAUj4mLFv8KkOCLrHwEsCyc5ugbanN6yOyzlSDG/tnV/d4zzc3ETr
	 8HG4EHiAgS/s5XzG6HX3Qt3WLzeRdtiWHcRFAWh7BOdod5PFpv7C89Cr4OZzrirMjics4
	 mMjf1Go8C2lhSv8ZIEL686Nl7DxiQvKIYmUxxDEn3CGi2+0viHrKeLGsez9o0CfMBV1ug
	 4k9+NMjt1+YW+VD92Z4DzgZ4uXkM8Xk9N1MeGFzYWWhbYkoLqIyF7kvz7Puj4azZA9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482275;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WJmNfBQ0hg6q5JGSL8gS99vUQsm7rsFVk13BH+WFbeE=;
	b=02b1ZbbME9Rhgou6nDxPpEu+BFX2cBhN41O8icFpIuziUD0rYwHds17qQnmGbKNX2YOo
	 HHBiWrnTor5GcXJBsOsJU9+G1uAgljeb6NRsckBN/wSvIpU3CvVD8FWuSZALbELa802vG
	 Y0f4Qt3f6GG8c6wtXisYJTfX7MtX1LhfIL/ANl5POFw8us6izaf8NL2/X67lbgKBp1Iq7
	 AGTRh7i5m/+NaTVolvH7Ocha6RimXo65abErvRkSht5dRdIyA5EqpjH0pYliwj0emT4H0
	 9u/v+zuf84rY+NLm2r24dxEAJgeQokq78MgPPeGq2Awq8X6PL2HqWjOSYjzqXzSxlDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TNoAkmO1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3156606A31F
	for <linux-perf-users@vger.kernel.org>; Mon, 28 Dec 2026 18:24:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TNoAkmO1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DE741F000D9;
	Mon, 28 Dec 2026 18:24:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798482275;
	bh=WJmNfBQ0hg6q5JGSL8gS99vUQsm7rsFVk13BH+WFbeE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=TNoAkmO1F0FoYLabCxu3GXTmV5qysOSsSPGp3d9xOqaSMIeXzvrfOcK4hnbi7D9Ae
	 kdPJnNUqMjsCDosdP11FskCWXcx4MioLBUK6BWypkuWy6OJlxw7TxFltQXcQsRyW4t
	 j2p2oQKGgmY57Ft35CTRFvSPTh6+RhTUDmYtDmYl5ysFaWmz7LMmeK4LbF4SFVQXD2
	 AN7Ewo+P1ggOZ0QZLQtG3e49ymQdq9+nABSOUJpr42mPk15RuBgmfnso7S1jF3i2rU
	 NgCMQaca5jrHUKIbKYr8wdqQdtRV2aPk/EG9yhCd43jLa3PFgN/zNzq18XnwCf5pux
	 tS6Ve2hdHO7CQ==
Message-ID: <sashiko-outbox-290709@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND] perf/x86/rapl: Fix use-after-free on
 rapl_pmus_core on AMD/Hygon
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jayapal Ashwin Nair" <jayapalashwin.nair@amd.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <b672c7944b491eb70dce13d898367f299f83ac7f.1798480896.git.jayapalashwin.nair@amd.com>
References: <b672c7944b491eb70dce13d898367f299f83ac7f.1798480896.git.jayapalashwin.nair@amd.com>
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
Date: Mon, 28 Dec 2026 18:24:35 +0000

> The global rapl_pmus_core pointer can be used after it has been freed in
> two ways:
>=20
> 1) init_rapl_pmus() stores the newly allocated rapl_pmus in
>    *rapl_pmus_ptr before calling init_rapl_pmu(). If init_rapl_pmu()
>    fails, rapl_pmus is freed but *rapl_pmus_ptr is not cleared, leaving
>    rapl_pmus_core pointing to freed memory. rapl_pmu_init() then jumps
>    to core_init_failed, where rapl_advertise() dereferences it.
>=20
> 2) If perf_pmu_register() fails for the power_core PMU,
>    cleanup_rapl_pmus() frees rapl_pmus_core, but the pointer is not
>    cleared. rapl_advertise() then dereferences the stale pointer in the
>    same way as in 1).
>=20
> In both cases, rmmod can result in use-after-free and a double free.
>=20
> Fix this by setting rapl_pmus_core to NULL on both failure paths.
>=20
> Fixes: b4943b8bfc41 ("perf/x86/rapl: Add core energy counter support for =
AMD CPUs")
> Signed-off-by: Jayapal Ashwin Nair <jayapalashwin.nair@amd.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/b672c7944b491eb70dc=
e13d898367f299f83ac7f.1798480896.git.jayapalashwin.nair@amd.com?part=3D1
