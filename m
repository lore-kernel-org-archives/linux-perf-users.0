Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711767;
	b=gOw92KSO7zuA+Cz+VQIcieBg2fFLCcLUebT2MFE2iLnSsXY2Bz+FEioi+ozzkKb+CJIg
	 ObyuvQKRGuaHZOYw9JS86CYWdbKEQT6vMYTYUyZkoMmOyOK92Q59h7DgKq6ndrSh1n43y
	 8lFGIg65dvq6+Dgy++HCXz8YkLa0yHAVe5rgQCCfwlDQnH6g6AyliUjn5t0SM+znOUuTk
	 6AZipOmILOdhsBDjwsGAn4et4f+dFzVWULlrGVoWLp05F6GQV7PEja//1ZBTGTbx0GaMY
	 pFzM6acdcVs4yN0IIPG0mp1T4osYrBFrE+ThfxiRFaKYAyKjxru0Zy1e/0mYAHK4R0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711767;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=ik8Iix3WH3kpPWg7E1OXNFrM/+NgYZtJXlskNFYKksk=;
	b=A+o7sXZbbm7K8A9VcvaRwot8Ef/Fh60WLu0CvkK6jc+0dEix/hOSGs9w7D05k3Vsz+GQ
	 7sg8IIgmbNFMKymBfsbUF/+uKqmHT9eWZKo4Rj2gFsM8TKPwWRCeUr+FiDHjGovf3CCFI
	 sy+InaMD4SlhTNhSOsxFbYBwywxQQUIyACnHLsSaCm9KX3uOLaQOAkpPEXU6lZhvfK/Dz
	 VIKcgtBEcpAVEEZgqHD7cCkcTmWagkl3fD26H75GtQggkaxeEnCKxCLdmxfXmUepogtR2
	 cbRqBzt67GzdaqbPVN/XpFiU+i+5bf3wHvxgiZorIlQiredEqMtkhcQivlubCjwXeWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JQc6NsQA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CE02606A31D;
	Tue,  8 Dec 2026 06:36:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JQc6NsQA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A09691F00936;
	Tue,  8 Dec 2026 06:36:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796711767;
	bh=ik8Iix3WH3kpPWg7E1OXNFrM/+NgYZtJXlskNFYKksk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=JQc6NsQAKgzWwNJM0JDpu8fE9jVJ3cpbPGPumbCKnNB90fzZhmIGz24V/fn7zJmxu
	 ZivWl2/i4ya9SE9x44ttOtQODqNDn3pKMgdfQ83NJ+CVvNJ9gUAD8GtU4b/X+PbH2i
	 WWjnoTzAIACEgyRqYfjODHD97mo5e5u1A3EOjTbBZZZ9GR5RD5sZiZmXW3VgIpqFlN
	 kQTuKkjPTEfHcTMmSv85P6cBYifAIeWg6heGaCWp/M/0Xfmjl7ZNqK+jfNQLWuf9IS
	 ssYLH6GGUZ/f0Bw8sZbwvq+LFUFheuonWCUOVz2TxO69+Ws+xSUSs5OEMXFhFG7Net
	 Bq+xyI6RNRdTg==
From: Namhyung Kim <namhyung@kernel.org>
To: linux-perf-users@vger.kernel.org, acme@kernel.org, 
 Ian Rogers <irogers@google.com>
Cc: linux-kernel@vger.kernel.org, peterz@infradead.org, mingo@redhat.com, 
 jolsa@kernel.org, adrian.hunter@intel.com, james.clark@linaro.org, 
 dsahern@gmail.com, andrii@kernel.org
In-Reply-To: <20261206023413.3078292-1-irogers@google.com>
References: <20261206023413.3078292-1-irogers@google.com>
Subject: Re: [PATCH v5 0/7] perf synthetic-events: Use PROCMAP_QUERY for
 mmap synthesis
Message-Id: <179671176592.3583059.9371779397515288170.b4-ty@b4>
Date: Mon, 07 Dec 2026 22:36:05 -0800
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Sat, 05 Dec 2026 18:34:06 -0800, Ian Rogers wrote:
> Today perf parses the text of /proc/<pid>/task/<pid>/maps and, for
> each file backed mapping missing from the DSO cache, opens and parses
> the ELF file, within the process' mount namespace, for its build ID.
> PROCMAP_QUERY (Linux 6.11+, used here on Linux 6.19+) returns each VMA
> in binary form, can filter VMAs by permission in the kernel, and
> returns the build ID read by the kernel from the mapped file. This
> works for deleted binaries and binaries in other mount namespaces,
> where perf currently gets no build ID.
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung


