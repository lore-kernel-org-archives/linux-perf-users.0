Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858254;
	b=07OhabG/MqeQawZQsh0eYK6oXJYE/ZqOVuj2GLvIuU7i16Fk+M0C8sbnODcTWPEMld9u
	 lRbnATXqAaQppgIB7lDhnTO+m320EonsYDGLEWP1+6US0Lv491O/jfIC7aQTFWHoiO5zU
	 rIzDnftiv+nSEIezpt9FS8qFKfJKJM0fk2UbVCgCQTjgoX4O6ReIPXH8SVjg330nLZCr2
	 gX40FjhIkRIB4bEEnvJ5Hs+nqIFqcsGO/A1fmYcDWzdB4oK8ukDOta/twYghMFKxwZD5m
	 Q8mXcU7y+KoYc8EHC4rKUiUmRO1J6o32Ww21QTt4RNIU+IEJ5cfQgarDW/rJEAx8mkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h/Amdc7l2yn40DSyQuOXrjHbIHHAVCt70dqO0Vaw/L4=;
	b=yoXbqNRWDjGvcAiKn6+Nw5DlFqk6GKXsSZH+wkaw1XUwxp2N9hKViZIsX1n3c9/EjAx6
	 qhtIXNVL12GHN5zzu+TRr+ox2xKZgR1UOKnr6+wlXJnVprhwPmy9/bZLfazgkypCpCe3g
	 ybyOj6NwJ3xsduYhxpQFEd82wQ8iPOOT7H/AvNuhz4bUKPQYvKQoY9GyhLmT7jdg2ZCOT
	 bUapQ8G5NY+gRjS+3C2HrtmN2CL2IADyqIn587XkLXGg5SpejJneN8vcSxG1M4+zzI3Oa
	 wAyW4ULWAxrSfHjcqW87mQg4nyK3gq8SPs56YyuCXqLUAdn5eCO0MHXwTnK8dw9lOyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QSZg7Ay1;
	arc=none smtp.remote-ip=74.125.224.133
Received: from mail-yx2-f5.google.com (mail-yx2-f5.google.com [74.125.224.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69D8C606A31D
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 23:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69D8C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QSZg7Ay1
Received: by mail-yx2-f5.google.com with SMTP id 00721157ae682-8b4c97d6130so4105187b3.1
        for <linux-perf-users@vger.kernel.org>; Wed, 09 Dec 2026 15:17:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796858253; x=1797463053; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h/Amdc7l2yn40DSyQuOXrjHbIHHAVCt70dqO0Vaw/L4=;
        b=QSZg7Ay1azjb3zgrkxi4Jtaoi9dUoBeaqDLP47khCjvHyqaHQFnkIdLhwDwQjSDoa5
         EB4wnq8hl2Ji+WrZ78iEf9TXsSKWc5dsmGL7gaSfE3SwDgvDc9QRPEKedHfyczPlxdMc
         381sq7CkAagTARh4U93wcQdLqxpsU1VDwmnsl6pcGPaKsoYZEgN+CkNdK5YZ+AWLpWFB
         hqcmtlHlySA10MVGjheTnq712ExMM4scZ1Jxo3Kj95bztwkT6NMcrR4WbxyOaP8Q8RKe
         Si7L3OcPtlOlzY7k610T2tShqJMyy2Qm4HGUHN9wm48xAGlciU9mgeJKzFqmdUhnNYH4
         rwWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796858253; x=1797463053;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h/Amdc7l2yn40DSyQuOXrjHbIHHAVCt70dqO0Vaw/L4=;
        b=RmrvV+1xHkd6D1o+zjWgx48fvh/jVn3ebnQdiN7fD05vZqbirCqC/N9wrBeAvhKppG
         I2zvvndSF01eG3109RpvgG7Gzw+l5Vtk/kE9WofkRHs2xUz4Hl2KOUAQUYdlPICLu/fx
         AzWWwkNyrP0bZb0U8HHQfZBClbnqkOeSxSW2XcpMbkuIGTmxe6ASUI50feDrbmFRW892
         3HqjEq2WxaCrNeWvt0sUgYf5gqVTIBUOCr16O1p/TgSqjXiSd6x/Cu9LqKVQkS3WslZ3
         IzCT4RBfCoQAT+oIT0dytlTUnQy+1VYW3lYiaoEva8cWpEJsqMlk/4SimzBDOi4TV5Nv
         3VQw==
X-Forwarded-Encrypted: i=1; AL+hErHRYYGGtp/Z/DC0GtsDaN+w56CddOpTFUf8ocJh424uD/Bmpt+SU1MTWDjDikMplrv3JVXbZ5ilw1pukZpnsqau@vger.kernel.org
X-Gm-Message-State: APuU4Z/MTQECuB4pT8RkwJAxKUK/w3Zd3DvW/HNSuQ9YpUS2CnPCK9Vf
	t2sEZ7goxKyx2oyIShpi8HIWEgj8G7nVLmgsRVMjs5HyuiN3ZjRQjf4=
X-Gm-Gg: AZFdTZexYMfNuhyr8cYTtQ2c0cWY3drysCtL7cSW8McuLyqQHuWMXvgkjmceSB7kFg3
	UE0QEJCoS1MMXvEMqsGlbvivbXKjQK4JGlGl04kB+23oPEqpVJTslKZIVJw2bbqqnEy2pGF1v2z
	j2FZYeGGAUbjJFrOlsS3SLwrD//y0my4uG07jaY8sm9E6NxMebQHU7FyD8/5OQGDwLQMBPsmHMM
	ko/TTbCrC7Q5M3KU9Dgn4frKGlpX/Ag+j1mYpHX6ntmurWGYkpsRfmr2I/gBvNsZKqaMC2idaMF
	f+SGPz6yQPbBafSOknDQLOo9VOG8Hum4nXK6y/P+8JQk2wI6X+1dENaWBmsYitBKJPYf+O4lk2c
	0RSNigvPnt7vEAZ3yf5fI8BTbm5GZ53vEZPJCnCZgFavsLn4KSCfZ1hTvC0lUROz26P/87ineZ5
	RMQlXBW2+XS7qrSRiq4wdE3Vrf6JHyNOz3yf9KvZhcpKKFqJYpMj6YC1/o5fRxDvU4jRM+SlIwF
	gukCipIpNa9MEhAp4l4zjwyhEZoa9NdY9pAVboliLShiorVArJ1VVdULbIn6ukqPO0z3CKQFOol
	JVJbwxqklWFfvScDrICv9CWEI6OBWShArqMc/4m17QwGvj+q1HUPxiR48hJCHeHYxvfS5EY=
X-Received: by 2002:a05:690c:e3ef:b0:8b0:d646:95ae with SMTP id 00721157ae682-8b735a49126mr16599697b3.18.1796858253191;
        Wed, 09 Dec 2026 15:17:33 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:9881:7b8:66b4:e3c])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73664d40esm16157477b3.7.2026.12.09.15.17.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 15:17:32 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Davidlohr Bueso <dave@stgolabs.net>,
	Jonathan Cameron <jic23@kernel.org>,
	Kunwu Chan <kunwu.chan@gmail.com>,
	Lian Wang <lianux.mm@gmail.com>,
	David Rientjes <rientjes@google.com>,
	Fan Ni <nifan.cxl@gmail.com>,
	Akinobu Mita <akinobu.mita@gmail.com>,
	Andrew Paniakin <apanyaki@amazon.com>,
	Frank van der Linden <fvdl@google.com>,
	Gregory Price <gourry@gourry.net>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Raghavendra K T <rkodsara@amd.com>,
	Bharata B Rao <bharata@amd.com>,
	Wei Xu <weixugc@google.com>,
	Xuezheng Chu <xuezhengchu@huawei.com>,
	Yiannis Nikolakopoulos <yiannis@zptcorp.com>,
	Zi Yan <ziy@nvidia.com>,
	linux-mm@kvack.org,
	linux-cxl@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	damon@lists.linux.dev
Subject: Re: [Linux Memory Hotness and Promotion] Notes from December 3, 2026
Date: Wed,  9 Dec 2026 15:17:29 -0800
Message-ID: <20261209231729.96509-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209062805.92250-1-sj@kernel.org>
References: <d229982e-2d9e-6a05-daea-935c39ecb350@google.com> <20261209054944.88433-1-ravis.opensrc@gmail.com> <20261209062805.92250-1-sj@kernel.org>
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

On Tue,  8 Dec 2026 22:28:04 -0800, SJ Park wrote:
> So I'd suggest you to continue prototyping and RFC implementations
> of the extensions for you, without waiting for milestone 2, as
> needed.  Nonetheless I'd suggest to develope non-RFC versions
> after milestone 2, on top of the infrastructure that will be
> delivered by the milestone 2.

Hi SJ,

Thanks for the clear sequencing. I will follow and review the
remaining milestone-2 patches as they land, and plan the non-RFC
hardware-sampler versions on top of that infrastructure once it is
in, with the open points from [1] in mind.

Thanks,
Ravi

[1] https://lore.kernel.org/20261126020416.87656-1-sj@kernel.org/
