Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797294323;
	b=yA71cUDkVX/JyfqIAshTOgIcTEMpVOlRWGaCXyA0yJRQBYmNxFd/x5j5AIQO1i6XEbrV
	 GMHYD+7VbLvs6g4hSlDtRgLkVeYNGXsRWgERTdvo15FKr2eZMzI1IyGhEpnx37Z0q8hPx
	 sQElvx5WM+x60V69y9NWjTWGW5XNI1XiGm7lMVxgq0HNWmUownpGFLmw6bAlmB2c0ufIi
	 FDmifTZMNBh0ycK6HnIp3uU6eI20rT/mGOs+/l56fS2AnZrs5WDorqNhYDz0zCAptoTtx
	 +4Bg1oGwXBkeTmb4uRSMJLh3UQqCsun/lrZfqXUV4G//6Drx9Yw28m0ivMKAPkibsZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797294323;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IHFNoBB38m0uOHyTcjvma9wWBPmo0HUrKcLJbRomQmc=;
	b=TV4rsTgpG+L4DwRiRnK129iPbbU1OtxhZ9Z2CyJlXi80xRc4brol+pKvxlSPF0AnVOaC
	 urbaDLEyFLVHcd3/+fwumRdsxeRJLlos6bvVBoxMRgvLCy5moRkk0cEekZPPiAYoiSt8M
	 ohxKhq4+FcHE4ucsiOuc6Yw5Y3je8Y6JmW94NjxgLA8p7gTV7MxX8P6ZWo6Oigf51UC8K
	 Y/oIZR62LX9K3zBX3EkI4gX7wBaA+14aWZRdBcAsr+UxxEk6QFG1v25cYX+CIHWz8xeWs
	 hjH5J9tlGJFwGYzTtK+5aD9kZW9kSu8Cc2a/RsNHM81K2gB/7VHcRfluKUF1VvRZnlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AjRS1sX6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A93E606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 00:25:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AjRS1sX6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10A061F00936;
	Tue, 15 Dec 2026 00:25:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797294323;
	bh=IHFNoBB38m0uOHyTcjvma9wWBPmo0HUrKcLJbRomQmc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AjRS1sX6qyDws4QWAypzVBwJ3eoChumuoFychudgIs9cb+hW1ZyWqMrfKX5zXvtkp
	 sdOPGMy7QkoMVcpdH6KuMoNLEwIqkz3a594CJ8l1LCcvXA8NfYmwpyF0zxkpXaB+U1
	 0wrYhLVp3fEiOgELAFaZ8UjGNkq+gXhrxb6KP09AIq4mWxoIGYHGweUddcWgl3zoq4
	 spU9PbYxDNx4s1YWbe3HtHFaxt8O/n0nRwFONpWtpqx3AbINsvYrho9biMunAkHpv2
	 P9K5Yfs2WRwq/m84ezMiIB1U0ZiMM8jmtQ1msK7QaAtwZTuWT5+cacnSY65p1EG9sA
	 MPZdm2JkxJ40Q==
Message-ID: <sashiko-outbox-269704@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 00/16] perf: Per-env PMUs, cross-arch CPUID matching,
 and perf_pmu_event cleanup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214234747.2858617-1-irogers@google.com>
References: <20261214234747.2858617-1-irogers@google.com>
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
Date: Tue, 15 Dec 2026 00:25:22 +0000

Sashiko has finished reviewing this 16-patch series:

- Patches 1, 3, 5, 6, 8-12, and 14-16: no issues found.
- Patch 2 ("perf env: Make lazy perf_env initialization thread-safe"): 4
  potential issues (4 Low)
- Patch 4 ("perf pmu: Add from_env parameter to perf_pmu__init()"): 3
  potential issues (1 Medium, 2 Low)
- Patch 7 ("perf pmus: Pass struct perf_pmus to scan helpers"): 1
  potential issue (1 Low)
- Patch 13 ("perf header: Support CPUID matching across all archi..."):
  1 potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 2, 4, 7,
and 13.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214234747.2858=
617-1-irogers@google.com
