Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585934;
	b=S/UKeEJKY8VsyTG+M0KLaf0ZS6i/p75b61rxlQ6aTg9YzevtgzsZgjTQhxDl/8aYya44
	 tA7H/7OVkW1qWH7eEg66vY3iiDI2fYpAZSSn+iKsRemyj6In28907QEHm0UhB3WGrGQqX
	 UCVXXhaMrCeKP/Nrys6MsvCpCs+liRgTvLIIKtAeWgVQv/2CUiErb+v71I2gMIKRS/K49
	 x+l6ZRCSeGd+TDpzivphlBNGifyTt7CUcITsDp3rFGdMpc/XPIkgjEXB8rGyhXJ66sJCA
	 /m/KPvYXx9fj8JeiSIL3s2tAc8ZJ3bF/M5bHLAH3cWdmWLk17UNGdd6M3wXFOCbJYIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585934;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=/IQiE/djcqE+aPQbgU+Di4JzCxaQsY/jIdhJz5bQxao=;
	b=iwSJxJ0d5IAtnttlfBXSgEZ4Kf+cHeVyZANHo+SkFq+z0KBiKe36m3PN3aN0hX5vV3Y9
	 ji2e+9Ks1jZfnopDdE29X48LSjpuGB/4FbzY98gcTUgc+GyUrgRXUXPZ2J3q0ZIoymlmf
	 IUDyBf31gnf1XwxO3Xgvl96wTVgFU822cjezPAzqflg5iQ7d1Cizr3dZ5UvBrkgJd8uV5
	 n5pAZ/I+lJ2QgWGHchY+Spm4iTpX3Seng25N5xQ55zCJXCHFvqbudFZXYWG5VraL6keb5
	 dXoCPO+g9AZjk9Ql3v6bscCQk022T7abf7AkXeQfe37oTQnelIxcTwgTWfTWT6wsAUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="f4RowQK/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10D0D606A31F
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 19:38:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f4RowQK/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCF8D1F0093B;
	Sun,  6 Dec 2026 19:38:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796585933;
	bh=/IQiE/djcqE+aPQbgU+Di4JzCxaQsY/jIdhJz5bQxao=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f4RowQK/YTYHKWByLnQuQaa+gF66O6QgGUrVkWE5dtXZNPoPf+IVTIvfYlLNH2zbt
	 9wNzGdrN4ArusXgXv3JCrIgbCTS+IhB/lPkhX8mNFHFIIa4EhHiMa53s5N4MRRLkp3
	 53WPqZPpHSxRiZ3RUmtacANuOmREv8kHnyL7Ok04CtwegJUugMcSAXtgiriK82Bivr
	 ZFGG3DsD0ZwjfHXaN1oJNcqfJPHEqqIPc7qiZ7j0qdR9UEq83+6i9eMbBtbgUWX+XC
	 utiEtxwOA9y5kehnuJX4c+jhzBIx0/w+v6jObUAl4VAbpMdvGMaPEmW9Dt+H6xkPSR
	 dOqRESmbgCHkw==
Message-ID: <sashiko-outbox-252798@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/13] perf test: Structure shell test suites and remove
 perftool-testsuite drivers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261206192116.139444-1-irogers@google.com>
References: <20261206192116.139444-1-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 19:38:53 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 13-patch series:

- Patches 1-7 and 9-12: no issues found.
- Patch 8 ("perf tests: Create a structure for shell tests"): 2
  potential issues (2 Low)
- Patch 13 ("perf test: Remove perftool-testsuite drivers"): 1 potential
  issue (1 Low)

Detailed reviews have been sent as separate replies to patches 8 and 13.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206192116.1394=
44-1-irogers@google.com
