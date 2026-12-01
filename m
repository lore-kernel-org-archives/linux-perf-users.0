Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796168631;
	b=jiGePmDV/g1Pyl1T5nfyA96teZ6DtKP641yXWerc3K4IeSvF30CVlH5wXbgEVvXVG1Kr
	 j+WoMNXjBc9fo8SCACXu+0qHf5x8g+jL12U8yrb7J1OkKRP22hHF7GMeMOe4jTkInFgKV
	 bvh9nFiJWgxnddltT14/b5hL6eq8MqD7jzwWlTsPU5fJK+8aIJi3KqFRr0xZ6n1rzhU0/
	 nSomaELA7l9TQMzmb8dIUrpDLeL/Nhb7JxEjXywseePFH4xH4mo62G1jhqbyqk+I2r16e
	 RJ0WKsXcfmeHW2GgH/3YaWVciCXuMUhxl/Vl0+8waiUhN2tsRbJehoBL5ZtlMgSmTVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796168631;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=m2BZ6G5IGKWG2KpJvDXFPT8zX4HLUio4gbytzURED1U=;
	b=2SinfZZlY+Ru/gnhTXToDBzO8lxHnDUVutIXI2lUcCBbInHd57vwUpRCxZX3zbgyfqu+
	 T0bTf38VjDbCGvQsm1hrvvJhAk6SQWluiKv/kzHncjYzl02shEuNm1X+uxlAPsyWkM9dx
	 Tu35Olf3KkqHBQeGGGubecXN8YEa8gVl/nEImDYG0kNfYbnusCBWrBgox5aHWBXxILLV9
	 uEiFc0Xz1ybgOY/BLLDJ1gdB0nU9qASJlqRajePzoh87Sk9yflr5+YrYSusQKd9dgK4F9
	 jgX0HJkVNHuwHR7w/KdR+NiEWNidaNMpytyV8EG7dcw9TKZ7es5qp3Ile3X6pFA0e8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VpF4hMu7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DA35606A32A
	for <linux-perf-users@vger.kernel.org>; Tue,  1 Dec 2026 23:43:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VpF4hMu7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DF2F1F00897;
	Tue,  1 Dec 2026 23:43:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796168631;
	bh=m2BZ6G5IGKWG2KpJvDXFPT8zX4HLUio4gbytzURED1U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VpF4hMu7/XB1hv6nMRx1myfiIFtMLPm05SwNL0rC6rp4O2z6BzAca6XbyooQoUiVC
	 +hGe/H4PMd2tppxuPo6m0qjnATumvyWfksV2+VfvsQ2a9eEiHrQnqRoik4MZhl++76
	 v+nd0BtCLaHjN9KO6HBqqwCGhUlZkITItOCnG+uQds2gX+EZu/z/lkqQp/g+l4OTO4
	 V2Knu4TyC+In5doxZ5Hr+Re8dmUmiVSCmOxzRSDWXY9Oo036BM+omO749bwQKGtG2J
	 +7QjQpiYYaJeU0SK+9KsnYkO3W71SBxwWG9gUj9I2xr4kRtPw83fdifGACnn94W1tf
	 Wij3cmXmvldTA==
Message-ID: <sashiko-outbox-244431@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 00/16] perf, kvm: Add PERF_SAMPLE_HOST_IP for
 host-side guest symbolization
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261201232116.1988791-1-irogers@google.com>
References: <20261201232116.1988791-1-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 23:43:50 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 16-patch series:

- Patches 1, 2, 4, 6-8, 10, 12, 14, and 15: no issues found.
- Patch 3 ("KVM: Add NMI-safe guest-to-host IP translation infra..."): 1
  potential issue (1 Medium)
- Patch 5 ("KVM: arm64: Implement kvm_arch_vcpu_get_ip_gpa()"): 3
  potential issues (3 Medium)
- Patch 9 ("perf tools: Add PERF_SAMPLE_HOST_IP parsing, synthes..."): 1
  potential issue (1 Low)
- Patch 11 ("perf report, script: Add host_ip, host_dso, and host..."):
  4 potential issues (2 Medium, 2 Low)
- Patch 13 ("perf record: Filter runtime hypervisor data mmaps wi..."):
  1 potential issue (1 Low)
- Patch 16 ("perf test: Add PERF_SAMPLE_HOST_IP symbolization, so..."):
  1 potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 3, 5, 9,
11, 13, and 16.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201232116.1988=
791-1-irogers@google.com
