Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795389;
	b=zhiy0+9yGslQcIrbbTpw0/N5/8Hw+z8RhU+orYbpG7soJIGrGapQ7d5b05/28RGXtJ2O
	 1WlnNLLBu3krq3cH4DMZ2pQooTdNmEDA8u2xZHy1SzMoDmXdGXltQjVvIOqfNDl0EPMND
	 snF2iWR2Rpl6Lq/a+GOc+7wG3RZXeq1C5oqGcnUOthL0VcbmCSFaf9x2VeBMzvdSoncpf
	 OVE72YMb/mqFBdY3XElLhZoiBnEUs01bfkxH/HNuYNcFnDJcMK1M6AOa+/yCB1AaiHoa+
	 GReEm8xYVf3aufv3hbF//7qeDo1sQI/pu6ONr4SAWmkFtD0/6AHkkI2mdHGqA7FlJow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dWXzdyD5P7o6YY2HOnXa13jDK9zR/18fPzyOw4ScQdk=;
	b=tTeFdWok9DiX9Uy1nJ/EyMsEKpS5HClMODn9wLc4TOsOrpanTVMCaHaeR64Af6zwDtIi
	 wpKph2vR56tvDHuypHF3J6o6Yjj6FpY3XIMR+SMhRkwzQeF9Z2oUmCCriN4tg0gqFmTWC
	 ws56TqhQ911/0wRP8fHez+7l5HA8l+ACeEojtiimQ80CprIY6NNpZhthNjroZ+reXOtar
	 KSGzz/a9xe8U/Bmk33kZzHD/k4MTKWzu1c5CDIquKfTfiMiT/5kzhNLnKPXqajvsQqnLf
	 DTQOrEajVWr5In/qx0sEEnw90gzlR3fhDAlCiPg5xq9OOcqMdqyr7fhAPiLfjKrtoiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qnli1AH8;
	arc=none smtp.remote-ip=74.125.224.135
Received: from mail-yx2-f7.google.com (mail-yx2-f7.google.com [74.125.224.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B95E606A688
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 05:49:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B95E606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qnli1AH8
Received: by mail-yx2-f7.google.com with SMTP id 956f58d0204a3-67a3d39e403so165353d50.1
        for <linux-perf-users@vger.kernel.org>; Tue, 08 Dec 2026 21:49:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796795388; x=1797400188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dWXzdyD5P7o6YY2HOnXa13jDK9zR/18fPzyOw4ScQdk=;
        b=qnli1AH8yvTirX9mZ5/TdJDPyiF8psNAIL+ZBiqk8pC3Ji6fOU7Qq/pvcgyPyxn2h6
         ZJ63ZtZDPYFrH1ce91CZZbC2m3edbLhg5V0+gYyNpXL2e6WIVSnTVjsTxNWkzZYNc8h5
         Fz2r6DeJiksQCNZqjBQXREy9RPfC1i46oovUEqDtkmVQVMvp/0JoFYogpU5QKvwam+VP
         JSyqhumIBpkuQRzFXfwZsrIbbX8IabiX7vxNvgDOnprcAC+2swDHbS4gzGwLOLKMhOtd
         j/CnOu8OP1hqFpcnu2vYHbu9XWyix/FdDJWc1OldosS/EhCeGxOhNwlhhGs5LRWQPIVU
         8v3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796795388; x=1797400188;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dWXzdyD5P7o6YY2HOnXa13jDK9zR/18fPzyOw4ScQdk=;
        b=RDDKchMkcyNxXwyXP5Wln7JjvAbp47vXJvhHnLr3Cm1f8yoR08m5v0iG9+ACO0Mp9n
         HyDDArOQt/miTQzdPcJmLkxK9KRySm6oQL48IKfVtWbixTFFuQQdrs849640HIEURyvS
         mkAEUjL+kN521E+SX3v7Pj5nwBtl3MSDCx/+kZ8smk5WEw516XccD7ZHBtCSvWL+sgsi
         JHSEoE7rbTZeEREoROK5bXJGhBCaEvzxYYw1xXT9Kxi2ufteAIwM/xpjweKr4VS87zkF
         IGndIdZ9TyaVuiKLPo5NWmtQeZyMrUbJpCGqo8YuD0wxFpoSkZCIKBCVIvsub/dG48Jo
         hRaA==
X-Forwarded-Encrypted: i=1; AL+hErFo0Mcii4hJZZKS7BW0LyUYZFV1ZXXhGfuIJT6gjQixgZ6MwcDruZGOUrTxhrw6l6TxNMuDpb3+HGqjpQ43ABk0@vger.kernel.org
X-Gm-Message-State: APuU4Z97qQMi8CTTDhvu/LoV2JQ8qPFEAFvrgupPhmx5YQhdFg98xcwd
	iXIzTn7I2p3TMtl8BGXSddRvBF1SkN39rVQEL17yLTiC1tU8cT64yCg=
X-Gm-Gg: AZFdTZeHtU3R78JkzhW9Yuk71ie3G6ovXgOeoYtCfKhVQ0g5yLIQ/lYa7+DaemVatIJ
	Kz2OLAlZ+AXzb9B8GLvFweykzVpWOBvyN8OZugDlmYoY7i2kxgTb2gVjjVjoPRKTyuPMMc5BmpY
	+11J7HawsTVTS6RcyIpMPpRrIwq1ouy/VHn6QrHSJd+hY+lTkxdHIG0Stu0Ts1F2XjAtYF+qb+X
	sLtgJTQ2CLjRjiNKcEX/1w4TANSvMKUdYFj2s47bBeHSQ6n6pNOzJLTfoIY+OESZUqXZW7I695K
	XDAy/MlNlR9i8FPZOkazkeds1hjcWjwsdgg4/MouEgB4m995NT/AY7HJ1k/AD1U1dMCG6u4YERl
	ggG2JZA8ef468qAe7hTg8t1ckqzvrli9QmrDIbRPEKJFwShoJwu1GMHwO5UZ0pLlkIywmVz9G1v
	lzkH8ayRBJl9A5GMMaTY8gsU7IvDgLVblH5v5Ta2gzBtCxmXj4AsDdmtqHGBEON/OP/egQncgHc
	C8xoEUF4rdVat9wKYF/fFj46SpAaL0eReVJs3cFFHTi4oIWMuCB3NbsUe0eeGWiVmkyZ6SbVuLo
	hI1BKToVKqYJgfdKupBB6ESTJcc0h+dMya/utdKdsBROnzpGL8a2FBwqPqesfs2YIZP/22HOUw=
	=
X-Received: by 2002:a05:690e:1384:b0:67b:f394:1d40 with SMTP id 956f58d0204a3-6802dafa646mr683851d50.50.1796795388220;
        Tue, 08 Dec 2026 21:49:48 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:bc48:7892:6a13:5891])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cb138besm879658d50.22.2026.12.08.21.49.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 21:49:47 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: David Rientjes <rientjes@google.com>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Jonathan Cameron <jic23@kernel.org>,
	Kunwu Chan <kunwu.chan@gmail.com>,
	SJ Park <sj@kernel.org>
Cc: Fan Ni <nifan.cxl@gmail.com>,
	Frank van der Linden <fvdl@google.com>,
	Gregory Price <gourry@gourry.net>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Raghavendra K T <rkodsara@amd.com>,
	Bharata B Rao <bharata@amd.com>,
	Wei Xu <weixugc@google.com>,
	Xuezheng Chu <xuezhengchu@huawei.com>,
	Yiannis Nikolakopoulos <yiannis@zptcorp.com>,
	Zi Yan <ziy@nvidia.com>,
	Lian Wang <lianux.mm@gmail.com>,
	linux-mm@kvack.org,
	linux-cxl@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	damon@lists.linux.dev
Subject: Re: [Linux Memory Hotness and Promotion] Notes from December 3, 2026
Date: Tue,  8 Dec 2026 21:49:44 -0800
Message-ID: <20261209054944.88433-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <d229982e-2d9e-6a05-daea-935c39ecb350@google.com>
References: <d229982e-2d9e-6a05-daea-935c39ecb350@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, 4 Dec 2026 16:11:12 -0800, David Rientjes wrote:
> Davidlohr provided an update on integrating the CHMU driver with
> DAMON, noting that the CXL portion is complete.

Hi all,

Two questions before the next meeting, so hardware-sampler work
converges on one shape rather than branches.

- Davidlohr, Jonathan: in the CHMU driver you plan to post, does it
  still deliver its records through a perf AUX buffer, as Jonathan's
  driver does [1], or does it move to a different interface? With a
  port of [1], Kunwu and Lian's perf AUX API [3] and Kunwu's DAMON
  AUX backend [6] on top of my DAMON series [2], the reference in
  [4] already delivers CHMU records to DAMON through perf AUX.
  [4] combines those pieces in one kernel tree with QEMU CHMU
  emulation, as a reference the two shapes can be compared against.

- SJ: your plan leaves AMD IBS, Intel PEBS and ARM SPE to milestone
  3 [5]. The user-report series [7] has now landed in mm-unstable.
  Your guidance would help us plan: should the hardware sampler
  work (CHMU, IBS, PEBS and SPE) wait for milestone 1 to land, or
  continue in parallel?

Thanks,
Ravi

[1] https://lore.kernel.org/linux-cxl/20241121101845.1815660-1-Jonathan.Cameron@huawei.com/
[2] https://lore.kernel.org/20261005-damon-perf-rfc-v3-send-2026-10-03-v4-0-b03452e137f3@gmail.com/
[3] https://lore.kernel.org/linux-perf-users/20261009160010.1829642-1-kunwu.chan@gmail.com/
[4] https://github.com/ravis-opensrc/CXL-CHMU
[5] https://lore.kernel.org/20261115205305.99823-1-sj@kernel.org/
[6] https://lore.kernel.org/damon/20260816142222.689624-1-kunwu.chan@linux.dev/
[7] https://lore.kernel.org/20261124153636.91854-1-sj@kernel.org/
