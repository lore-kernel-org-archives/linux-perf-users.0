Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797235204;
	b=ZBXubbT7A6rWiSxGkhIx/D3fhTSeZyR4ykZXdZX+FigCiZrVIhfjbRujZASNqf2aOriR
	 sOYKn+ZhzNmtiSndaAkWYJ2BmrM2l1yiga9S76udDLea/N1XSUmwWSI/q1yslXKqkKMYG
	 p3hdKECykpmQTdqHe9n8t4ups4autUoW97jpeLNtVWPjufinjQMSwAFX+BFAFJVRfhF2b
	 KsXVHj3kzhD+m/XNW2yHuaCjW1tnUi/Sv+coipoAc5HTco6dO9C7Ce8FCk4RWSdplTIJZ
	 MMuYL+gDEgfJf9JKyxFpzvuvSI208AOL9Pm3fYukzWup7FIs/QedFaiwQzxKW3sfFAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235204;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=m2V2ahGdrtQQTKtFCmGLZqhBIGAtOf3eseU26z0x5/k=;
	b=4JYcM2JP3MvVlSu1jQ4YC3TyQ9R0Q23am5QFx1JmCb07wWEA7V3wwLUKzSRjkeEWXc+A
	 JRZ+nzasAva5yZ3ZFtg06+K8YVyEJ3urlRzKCVxCmpphRAkUxuA40UxUK8yiFl1vlela5
	 Hl4TIDKtwRgDlLvOC7FI0344KmVMZ27rtQ5rTlLFZOBqlbbDSP8Eao/hg2UgGm2Lxkrpl
	 pF7SBqoBp1ibeJdya40G8UDdqkxBIDV8mFFtfSVXJwReG0FtNYfuhOX35RFnYHhomv51t
	 ouFojh7eTaoonsA5t86nfUM4tooo9SQ0B/hgMcwF/+2meze17M7EVdndwaOatxLeQPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RufQ9N0M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFE54606A32D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 08:00:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RufQ9N0M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4032C1F00936;
	Mon, 14 Dec 2026 08:00:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797235204;
	bh=m2V2ahGdrtQQTKtFCmGLZqhBIGAtOf3eseU26z0x5/k=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=RufQ9N0MGCC+Gjzfi4nXp58S9xLM+j6hiwnf8Z6fqWTs/+PoPYFAhqDcU4R9v/bjw
	 D2UI/aiJRBN3xLzYfSpTk7G/YjO6efOv/2M0ekJttywpyojXmrA1965JedWYxV+MY7
	 5aHTgol680n6bIPheiIUV2sjE/uMeANwPWXAxmtenvniTH3EfbY192ix6XBg7kyquO
	 wUVTumFQqP1fZmqGma63y1oNO/3g0h5eyLII52Q6FNPU4dZNnfoxpXZK3v4G/kHWtw
	 rhzdascb+W0OBFLgB67g780QMJcBbFmzVmciiK2Y8j7c2+MbzXWHsyspOFmeeT+rzj
	 fxdtYu0TwSJwA==
Message-ID: <sashiko-outbox-268051@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] perf session: Unmap remaining file mappings on
 reader exit
Reply-To: sashiko-reviews@lists.linux.dev
To: dong.hd <sakamotopika@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261214074734.3343156-2-dong.hd@alibaba-inc.com>
References: <20261214074734.3343156-1-dong.hd@alibaba-inc.com>
 <20261214074734.3343156-2-dong.hd@alibaba-inc.com>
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
Date: Mon, 14 Dec 2026 08:00:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] perf: missing Signed-off-by trailer in commit message
--

commit 35a676fa6ed93257e9ba5337f38cd694d2129d82
Author: dong.hd <sakamotopika@gmail.com>

> perf session: Unmap remaining file mappings on reader exit
>
> When perf record switches output files, process_buildids() can read
> the file being rotated. reader__mmap() unmaps a window when reusing its
> slot, but reader__release_decomp() leaves the remaining windows mapped.
> With build-ID scanning enabled, five SIGUSR2 switches left five old
> perf.data files in the recorder's /proc/<pid>/maps.
>
> Since --buildid-mmap became the default, perf usually skips the scan.
> To reproduce, record with --switch-output=3Dsignal --no-buildid-mmap
> --no-no-buildid --no-buildid-cache and send SIGUSR2 to the recorder.
>
> Unmap the remaining windows at reader teardown, after event processing
> and queue cleanup. Clear the session's cached single mapping before
> unmapping. Use the same teardown on success and error for both file and
> directory input.
>
> Closes: https://bugzilla.kernel.org/show_bug.cgi?id=3D216995

[Severity: High]
This commit message is missing a Signed-off-by: trailer, which is
required to certify the Developer's Certificate of Origin before a patch
can be applied to the kernel tree.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214074734.3343=
156-1-dong.hd@alibaba-inc.com?part=3D1
