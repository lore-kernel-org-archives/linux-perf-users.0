Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027555;
	b=fykXXt6UBbomWcUq0HN2ocAV+VIPXKRUZVaW+SOqRR8LIQSRXSMkUo8SAnsKxaY4bZyN
	 WjCi/ce1IWuMHl2mL6I1tXVVsWX9hqQBiR3QE0q1QuDegHx2JUC2T+K6sLEmDegQBg8g6
	 GFC97fK0ypk5aghK0+pBZs58ATiPFge+ATeNBWncaJ2WSUrnpk1PalF20gRykMvDjpNKe
	 IIrXO/LYLinjCV2V/fWGXr+HkIAQzgbLnKoAX81z1PVjMDF5O0CUb7mP4evzAhitPu6nj
	 w4PZA88n9byKIS2wE9AX+rPNUWot887QSROkcrfGTUdLZyJUP/3TwuzOvrl5rhH801Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027555;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ip98kOmStVteYRkRQLHCv5n6Y3Vh9QYGPBUCeFPBPjQ=;
	b=l9VebhmHRggwDuHMLZqbXNR451913yxy/tSKn/8zRg23c+x4mCGSnjzNZF64mUsp+3Wv
	 lw2FA62myxOfeGu1mHJAjEL9FlPLfEa9ifggrKjLEUYfw9JeSA4koC9it/xDHXIpyKzQN
	 7crhLr9ujH9OmiPyerJv3A1/3s8cbv4uum0riW7HOPsPHbSXvQQHUVQt/TdDE8RLQtjZZ
	 h+l7FQ/K2QhrzpPJmsxC9WaNT4geZpos4Ky9tG8MICfDltJK8T+hQCh/XTO8rTpIxMlZA
	 FlQO2mWy8qou/DTLkFQz8bM4a5NBPBw/teqSyr0YR+I/Ob3nZLqKSZigz2s3GcIPjsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Nhyi/CEU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FBB6606A31A
	for <linux-perf-users@vger.kernel.org>; Wed, 23 Dec 2026 12:05:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nhyi/CEU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A7D91F000D9;
	Wed, 23 Dec 2026 12:05:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798027555;
	bh=Ip98kOmStVteYRkRQLHCv5n6Y3Vh9QYGPBUCeFPBPjQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Nhyi/CEU1LzRyGaDJpc6havsekXmDVdIHt1NORYCMZQ1e0v159mJxU/2qAKXWXjRI
	 wcYiwWWcnwdvurE1rOUr5BMd2ciZnLE0TgS1BbGXmiNwcoJQez0OS+/QmKhjs+s7aM
	 oDLhsP0QWtcgq+xeLUuejFWJrgJWvKFKGCB2WsRmTqO54n8lIy9LiNVomIk8VdNumE
	 xrNxxPPSzFNOeDUdYsw+Zm0LvK3rhAXs3O/gbZXmno/hu3kZWF33RgptZtoIuJNx91
	 6wl/VcoCUUIbEHZ0CFOFy770D3wcAcXurfPDla81XSp28w5bkOvdErFKEDXsM3HMpo
	 GtP0GkbOc8hcg==
Message-ID: <sashiko-outbox-286051@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf: nvidia: Preserve C2C GPU peer indices
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261223115752.2334645-1-jiangtianfeng@linux.alibaba.com>
References: <20261223115752.2334645-1-jiangtianfeng@linux.alibaba.com>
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
Date: Wed, 23 Dec 2026 12:05:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf: nvidia: get_filter_mask() maps absent gpu_mask slot to
  active GPU
--

commit 5f620f3223875396fb2c6c20d3c98a13482f8dce
Author: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

perf: nvidia: Preserve C2C GPU peer indices

This commit builds filter_default from the enabled GPU peer slots in
nv_c2c_pmu_init_filter() and iterates over C2C_NR_PEER_MAX in
nv_c2c_pmu_read_counter() so sparse GPU topologies such as GPU1-only can
be read.

> diff --git a/drivers/perf/nvidia_t410_c2c_pmu.c b/drivers/perf/nvidia_t41=
0_c2c_pmu.c
> index 8130dac67154a..79f4b190136a3 100644
> --- a/drivers/perf/nvidia_t410_c2c_pmu.c
> +++ b/drivers/perf/nvidia_t410_c2c_pmu.c

[ ... ]

> @@ -850,6 +851,7 @@ static int nv_c2c_pmu_init_filter(struct nv_c2c_pmu *=
c2c_pmu)
>  						data->nr_inst);
> =20
>  				c2c_pmu->nr_peer++;
> +				c2c_pmu->filter_default |=3D BIT(i);
>  			}
>  		}

[Severity: Medium]
Does setting filter_default to BIT(1) on a GPU1-only system cause an
explicit gpu_mask=3D0x1 request to report GPU 1 counters instead of 0?

nv_c2c_pmu_event_init() does not validate event->attr.config1, and
get_filter_mask() masks config1 against filter_default before checking
for zero:

drivers/perf/nvidia_t410_c2c_pmu.c:get_filter_mask() {
    ...
	filter =3D ((u32)event->attr.config1) & c2c_pmu->filter_default;
	if (filter =3D=3D 0)
		filter =3D c2c_pmu->filter_default;
    ...
}

When GPU 0 is absent and GPU 1 is enabled, filter_default is 0x2, so
gpu_mask=3D0x1 evaluates to 0x1 & 0x2 =3D=3D 0 and falls back to 0x2.
nv_c2c_pmu_read_counter() then reads peer_insts[1], so queries for
gpu_mask=3D0x1 and gpu_mask=3D0x2 both report GPU 1 counts.

Checking whether event->attr.config1 is zero before substituting
filter_default in get_filter_mask() would avoid misattributing GPU 1
counts to GPU 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223115752.2334=
645-1-jiangtianfeng@linux.alibaba.com?part=3D1
