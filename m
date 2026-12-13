Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797192975;
	b=MvQxo6y3h+kygGVhQFZDhiHjxyv5nKWhuCBSLJjPGYUBm84/nJI/D8zMM8S34IWIGw6O
	 +M3W+uuNRpYckvseBKGKnkomgOAVFW+Slx69pI7Krl1ayKd0af1zk0QuHLnkjWPoBeUJW
	 IUyp9tGkkK2OgOspoFzJ18RmRjpxBkwVq69fZ+gLtCPSenrPqMWT1QJtN60bun6ewnDDb
	 KdslBVOcVMbsFz9zGqwRWlrRWncAXsWkN3FsrKk9vbCQu+A4nZ4j4WH8klzsQeGNY3oaS
	 unkXttGvR1lDgI4c6nyeiXe0VTWEipUBwECrcieztpNiSEcXXYY6AaXH26lDX4ofB2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797192975;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=oEbvTadVb+ZDHU/slT5Oxxqscth7Speed7JQM9/YJ/8=;
	b=ffQaFEpo3ETfzhP5Pem8GLjrlAeF4nDbhQ9nb+2+NNgl7z9sZ7NOAvujYDChygyBdr79
	 vSP6My3PZqMRY447Wi3ZyHiWmNyQdykFUaZnhw4E3Gy903bmyfhv+32ss7fC2CioFozxG
	 wC/0mUKXshMAHbEUVYlY5b7SyBgcJl6aUJVjY3loy1b/c4Hi/voCmSUKEuaI6BfWUeTmL
	 2Fjy4U0wkNi2quAeUaQVwHTEPLCAK5KkRaIUvGVmlxyKb+NTQDlfn4OFhBc4LTljZO8zx
	 npwhowvCYyH5Mj1oR8gf88VoGgABaJjFSVsooeiCZRde/lPU3XytvrzBZjUVfP6ixVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iOJYFc2u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A276606A339;
	Sun, 13 Dec 2026 20:16:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iOJYFc2u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50BA41F01562;
	Sun, 13 Dec 2026 20:16:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797192975;
	bh=oEbvTadVb+ZDHU/slT5Oxxqscth7Speed7JQM9/YJ/8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iOJYFc2uMomrIMqG/htsk8+yKIKfdk/P8/9uxgUtKxnAHz419Q4NMj37WjWbxY3EB
	 tpASgeWrGLs0bVEntB91I2G+bd/qxq9Mf7OjFwCr0etSR7xJjOmQJ0VbGddlr/vr9m
	 ycnFYUsT0W68CTuNZUqjBfGbVpAbo79fjexyY2bw8PVRsCSPBEecn0n66mlGe6hMFk
	 mdf7tqNlnP87ZLa3loyOl7iR7mIEWDOmhe80GeWkcNsXbvkQ5vAZxx6lP3rhLoAt3m
	 77UUowwvsAhYjZHMsvZoNSJnEZVPdyjCJrJmhA++JQgOq+GOMZ8jeV8bYxE5w499OA
	 YwIrT65HZ0OqQ==
From: Will Deacon <will@kernel.org>
To: linux-kernel@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Hauke Mehrtens <hauke@hauke-m.de>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Besar Wicaksono <bwicaksono@nvidia.com>,
	Ilkka Koskinen <ilkka@os.amperecomputing.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-doc@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2 0/3] Support for BCM5301X AXI trace PMUs
Date: Sun, 13 Dec 2026 20:15:30 +0000
Message-ID: <179717813087.1315691.7510570354150056155.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261027175124.3518239-1-florian.fainelli@broadcom.com>
References: <20261027175124.3518239-1-florian.fainelli@broadcom.com>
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
Content-Transfer-Encoding: 8bit

On Tue, 27 Oct 2026 10:51:21 -0700, Florian Fainelli wrote:
> This patch series adds support for the BCM5301x PMUs which are AXI trace
> engines present in the chip.
> 
> Changes in v2:
> 
> - addressed Sashiko's review by adding the appropriate title length and
>   group validation
> 
> [...]

Applied bindings and driver to arm64 (for-next/perf), thanks!

[1/3] dt-bindings: perf: Describe the Broadcom BCM5301X AXI PMU
      https://git.kernel.org/arm64/c/246e76ff5257
[2/3] perf: Add Broadcom BCM5301X AXI Trace Module counters
      https://git.kernel.org/arm64/c/0cfc11c6c689

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
