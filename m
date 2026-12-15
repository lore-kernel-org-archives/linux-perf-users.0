Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364912;
	b=HUxG1DOQpbbvr17HOz+D7KLRx0FtDsmUPMfMGKvOghHonRzQgjKpLqJ7yhEgdIqt7yL7
	 RxsD+hyO3z1hFC6hxGLwn7iCths3hJrBfs+Lg8iZOID03Kwd/NuFkxsXo2uE4RjcVNQ/2
	 xblf2DUdAM9pc/qmnwDqEABUkgkqu4X50Ef8thx/UUYXR/ZZZg4NdG7O4mg8ThbM4q5vj
	 xhmjYeBYQpn0zIacYEl/2UnzRfpfepIndIWDznFM/bBBab7Zi6TtWruqc7VAbD6/SlrbW
	 vGqg05C92DlvCLcxR5IwQkc+SiPJ8Mon/6RkVyPRW7i/RhyTkEHYh3eADrmnt4HIW9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364912;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=L8loXQAs1SXPVdiiy717YbL8LqyBSNIqk1KBKH6+KaY=;
	b=SbRRN9JQIzKgBJGfDRFk+JeL8UJsPr5c+QvJlXxvIl2ANm9pOwQqrVIWSdu075ReiVt3
	 56kVVJ54XbiPudxmd1FvXzOAPAU8JiVILm7ZAfZFrIK0nYafh8ZanR4ViP0hklb2nyK6Y
	 5gkq9ISvdr9rtKuYBtj6PU0BqRjcaTbGqQ/hRbh99ONu3PEu+tDEGMjBddccdycTagscq
	 F6TZO1Ffs8WhsNkzInwnkvGNywohqD0dXrVgLD6maafbeO3NGjY9pWP8g89uTz9D73kXp
	 dXUvFT9lr0oxaBu5q11JDxZp0HJ5qiz1bx8UoJtb+raqmq6BpnRVEj1GAM8GwdoMRBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YCm+OaYp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D251606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 20:01:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YCm+OaYp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 841921F00936;
	Tue, 15 Dec 2026 20:01:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797364911;
	bh=L8loXQAs1SXPVdiiy717YbL8LqyBSNIqk1KBKH6+KaY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YCm+OaYpo9Yqgj2bCeCQykD+OoEomc4e2G2ozMmf8fn4WUFxZX/Uibf6xF/qmCH6F
	 q8utwBFiRa2Ct75KV3jGILlD+Fl+XPHJx71T9X259JJflFveBBy+ZU809zKSXVVyQz
	 oOjtygBPwrt2JFUWD0JPVdNlbInJi1/suDEzebvb87E5xpZNJEdFjzkTttr5VP2td8
	 DWUlLAt4RUACpQn9fZyMDYV+syYqclO/x7Q0BNIbSYsNDnPMkHXLDQomEDhJP37rjN
	 h+4q32N7fnX2IZxC+WiejjMraAww1DoyG0eQ0FJuG1QZLrMaBpbySgaJ0tgmi3l3TT
	 XKHurjfWvmSZw==
Message-ID: <sashiko-outbox-271417@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 00/14] perf/x86/intel/uncore: Fix 64-bit counter
 config
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zide Chen" <zide.chen@intel.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261215193523.985078-1-zide.chen@intel.com>
References: <20261215193523.985078-1-zide.chen@intel.com>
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
Date: Tue, 15 Dec 2026 20:01:51 +0000

Sashiko has finished reviewing this 14-patch series:

- Patches 1-7 and 9-14: no issues found.
- Patch 8 ("perf/x86/intel/uncore: Program upper dword in generi..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 8.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215193523.9850=
78-1-zide.chen@intel.com
