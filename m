Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796039772;
	b=y0Uj9XCiGq0koP/huP+uELr19fTa+9MJnsiWsGvI34H9V2ayXVelay0a97PKW+fsWFIW
	 IcKGqziaEnTqzptaQW391mJeoeSwkZwuida1ey45WdSNGtnIUv+dpNz31OlqKWqFURFnD
	 pLU6CMyjwuWppQtFzgRSJustRba5RC7AbLcktIfoKeopQ0AQ0S7yWIlp2xi9aW7mS7oUP
	 8TpzaPksJIJrH3zpyZ4UwxVx5M7MPKm2+NwocXS76V8zoYmTkiQZu9EfMQOrRWxxLbEeo
	 y6TpsIL3FSeaIEcvm23ySNC9658zOrISwShS0UWAV7XmTUcBK9zMTzczUF6xdLOpu0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LyMoB/+buuTCJZMAEg/EDFxrXV2zUPBgPMwDSNwGhsY=;
	b=dwm65nh9XfCRxWng4rMRnvlJJZ9zneUyfDREFtdjGxKCKC5U+JhxtM0ukMIfSsCrI9Xo
	 yYYj3igjD/34jZ20KKle94kn6xMDPrPjGj31nsqT+pR9z0t2GUgaqFBGH8FlJFrCL+qbc
	 W+YcQNYh3ABWvdGWDGCyTakcVpKQ0sFayAaoAAUZGtdtjO6Z5pE8tqF/+Q6eRHksIc9UR
	 Ax1ynTmeB1pTaddlkjO9Ud6SoCL5i8Pl7uj2rOOfxk/SDHfrZWv7qk5cyM1nzY6M+lnCP
	 /yGI6skCsGnqfrTpWQMCb3rKOI02s8Nu2HAOPnul//c4I5Q+3BW6LUpF4EWopTTTBGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d5GSpoqe;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09A2B606A31C
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 11:56:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09A2B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d5GSpoqe
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8a07078200fso5343784b3a.2
        for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 03:56:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796039771; x=1796644571; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LyMoB/+buuTCJZMAEg/EDFxrXV2zUPBgPMwDSNwGhsY=;
        b=d5GSpoqeVstLBOB6Grgq0ZScqkbLGatpqar6buhUuHJgEzXoafEeGwSx4OWYzS1DP5
         X23QAcTh3AmxOkQsXTbxKq7TYAPHC4+ObEtndHnTk8Q06eC34fG8fFh6VO9DnRtQ9ME+
         8LDfJNsjOhwgyTJshQ6y7HQTEY/qi26ZdyALzl6cE7eySLNMKnLY++3RyGUbXsnnnw64
         cvqc4jBboDvkBQU0Lt244aFRXT5vPmHJLZxFqqai37Q+4g963GeUQm9F7MFdGWb40eGy
         kdcmg3iVLEy7rbin2H7z7nFZgUbFbFX93HT6JbpuayYGBNP0HqBIAWSTS0mwX2iEe3zp
         WJIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796039771; x=1796644571;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LyMoB/+buuTCJZMAEg/EDFxrXV2zUPBgPMwDSNwGhsY=;
        b=z7viNPCq0NPYHy/W2YovVg0vvINCSS166tQkQngWWE/ljRLn11BCUy5jLq49Vy106I
         j6eZyBOH7b4S5hYDWxpf78H3rbl4ucYmWB+EgK+TPKXka+BTNqzKrRgAZjJA1OiKQYCF
         yDoucuL9FpfMp3vqmud/ZpZPK82+5lr9gTJQCaWyVYrX5Wh+YnO9R4fND7PZeuyqky9s
         JFmDPAS632t3fiZhrBAhWvRKD+5vCL2+zzguZM5F0eS0dXHQ4H+liR3jJUaOKSDXVhNE
         /LuHAwge0jBx0LUloUfKgKLMduMIVotv7EMI/XR8Wi7j3jRYguiYyPMZvRK/GcUnHV3r
         gV4Q==
X-Forwarded-Encrypted: i=1; AL+hErEoJFIzRwMrfFd3GyGDMGEpc0lpBBKgaA6Eagk/lFZN+9wYQLQ1JfSWRi7DInWpbeRn0mDUSMSMo9NR7e4oLRTh@vger.kernel.org
X-Gm-Message-State: APuU4Z9yHZwGbwVqqFcKpsLuLxTSld/mILhvYfd0x7gcKhTlQYQ3j87I
	HChjskd83Hu5DglsFaQQxy4BshNXh802qGc4Y4CuqLTb0iby9T6eCejP
X-Gm-Gg: AZFdTZfJ+XzenhL+kMorOvBSHrzw1htYcMQjFS/HkQFQG4o2VtqU/S1lhqVi6dRt8br
	qUWOQe3ZITwIlKz48QAgjCI+gypKsGf36pKEUBGavaj3Z6upALtPKgjmhJ3eh6yxpHNOzeVVYji
	LEPJcum9g+hmBju3dxBgD05RTOMcuQCeX+qANjOW2IlfEbFlVx7kbdxAixUuFWDMH/FNEAo+Qmw
	NUtw8uaDKIOY0TZ32OE4a098Cu5VZ4Op20tEg6VQw6C6aoyTPiqKtxWbWvDiqUPr2stFISSnXKP
	02r+zJWwfZLjtYXg24LdJIymSf1kVilrvbqsOLT4NDXkHwTgOfQMju97Dzp5Aqah4h7YKR3B1aH
	Y3E3wTGLns8cJnganSgYH9Q49XbnjR77obOaXq3UIS1D/2ZoklgAs3csluUnWYAlCh14CdvtopT
	+FvwFx4chljowbK+X5ET2yu4QtyBeFPegXOcJG/fGNKhdH3ZdUVWLIMZTrHCp9f/iFb9f19d5Qn
	yfpiy/A25ouy4m+zra4f8cj4dzrMbilMTl7kZvbz827mWLRrwWACtRPUd1X2c5pc1t4JvE5+1nT
	2wm0xcx+IyrB+YlGyy6r7gxVsRU+CMnhBA==
X-Received: by 2002:a05:6a00:aa07:b0:874:32d1:d3d8 with SMTP id d2e1a72fcca58-8c87c196752mr34003962b3a.21.1796039771382;
        Mon, 30 Nov 2026 03:56:11 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873c1cfa0sm17356742b3a.48.2026.11.30.03.56.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:56:10 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: james.clark@linaro.org
Cc: leeonion.muyu@gmail.com,
	leo.yan@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	robh@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] perf: arm_spe: Validate the inverse event filter against PMSNEVFR_EL1
Date: Mon, 30 Nov 2026 19:56:04 +0800
Message-Id: <20261130115604.1129953-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <"da259d87-6b50-4598-9c7b-8f2aa978d8a1@linaro.org">
References: <"da259d87-6b50-4598-9c7b-8f2aa978d8a1@linaro.org">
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

From: leeonion.muyu@gmail.com

Hi James,

Agreed, you and Leo are right. I'll drop 1/2 in v3.

Thanks,
Ping
