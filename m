Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797384005;
	b=gRvJScEmj2OT/KDXznPsK2IC2of+iVs/DT4ELgWuR0AVCQnfXu5+qTDrUx3bHJ0PlOnX
	 xWx0Fkb8BEor++KocgziQnrVsqauJAhvE2SE3mP237NqkDFcG6kb96Svff659YNoa1rqu
	 t4VrmqsX89N0MOj84Z0m0njwNMMrmJSkUpoA1I1UW7PsyqUF40wpC+uPMJFRUKukwv+/+
	 NcOVaF0DEBsvbgODbsPj6H4R/9FKD/YWHJeE5a4fIBlSkLJ8eR0II0Ff1d7c8E/e9z5/H
	 OMWbh+yTjrgVQaMXjCDC0b+MUKucgQ6lW6XIZ+LDtHtB5dFqwCdyp3CrgwEwuEyABvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384005;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8frhmmzt2FHR1JrkQzu8dNt+9jImffGCKBGs3PMzOTA=;
	b=qmWXWI/3YbkIbM1PiSPOe8bz/qm2gCpizstCwN5ZUXZrwsc4pSm4YUThlxyN72X/u6yk
	 +/ftbc1gzkvyuTGYWei9DO/ic6V0MMDmo4FD0TEAzrkmuGZF3FSBHsmqiARt6sXZLOUE2
	 onICcnWwG30dOy2G5Kib9aUOHCl3AoMkR/6LCMhnU11EH29nyKx+Ga7DJyF7ipNrWP/EV
	 1zWl+ThVwhxpJoAdJeOki9Wv90tA90eDXFhcnSWglThUwM4yaA4UckoVKru1bSx8+IkRy
	 TveWeKx3V5ba+agTuattCV158ak9EfteH1IfCfdUC3wWDIlLCjnNq61pNMrbjx/GkZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RSFpjngW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 362B8606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 01:20:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RSFpjngW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0D9A1F00936;
	Wed, 16 Dec 2026 01:20:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797384004;
	bh=8frhmmzt2FHR1JrkQzu8dNt+9jImffGCKBGs3PMzOTA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RSFpjngWmd54Knt0KffMYoDMaLYtbBKqAq6AyLcJrDZiorqA6+t38JB28fbxadYLK
	 W2Hh4Oa3NK8crrB6uOK6zMLupjNYMwhgYT9h0kYtiP0AGm1oYD0KgUg8r+lz7bS7In
	 13PczhfhwaYm3RWt82Cg0uWySl75JnYi/7ZYbxWdYJRRrIpLTXfgb/sgffT8l514xA
	 9BJMrZD7EBItRDsAZ+zIKhF44L3BHjbK49zMQ/WJdKv9I7fqq6Tfp/8geUhQtHdldC
	 PeB+AmCkjfpG/n0oW9EtUrmoyOrz3gpcIDd+JQ0tJE1OLt9Kx8Tjn4vXBGEEDbV2JS
	 ERP0UO4TQtF8g==
Message-ID: <sashiko-outbox-271762@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf/x86/intel: Require PMU v6+ for Auto Counter Reload
 (ACR)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dapeng Mi" <dapeng1.mi@linux.intel.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261216010000.687194-1-dapeng1.mi@linux.intel.com>
References: <20261216010000.687194-1-dapeng1.mi@linux.intel.com>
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
Date: Wed, 16 Dec 2026 01:20:04 +0000

> Auto Counter Reload (ACR) relies on the PMU v6 *_CFG_B and *_CFG_C MSRs
> as well as PMU v6+ infrastructure (dynamic constraints, late_setup, and
> v6 MSR aliasing/address offsets).
>=20
> Currently, ACR enumeration only checks the CPUID ACR sub-leaf without
> checking the PMU version. On ArrowLake-H (ARL-H), which reports PMU v5
> while enumerating ACR only on E-cores, ACR is enabled even though the PMU
> v6 infrastructure is never initialized. This can cause a kernel crash
> when ACR events are created and scheduled on E-cores.
>=20
> Since perf currently cannot enable the PMU v6 MSRs selectively per core
> type, restrict ACR enumeration to PMU v6 and later.
>=20
> Fixes: 1856c6c2f841 ("perf/x86/intel: Add CPUID enumeration for the auto =
counter reload")
> Reported-by: Michael Petlan <mpetlan@redhat.com>
> Signed-off-by: Dapeng Mi <dapeng1.mi@linux.intel.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216010000.6871=
94-1-dapeng1.mi@linux.intel.com?part=3D1
