Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798098139;
	b=va+h2K3/Dg43YFEZKUeE0GfVvydtzedPCfaR1X5WgNiBK72mBk1L8iNxFKULkUBBpZru
	 WooT/qwp8qzQmy2Q16XXHubmsKqHMCN+IMvboMiE+FyBqL3xImNigqApd9tuQsXy1D1js
	 KG3CLG4W69aIVoM8NW4QYkoXeWCM/fHBZ4BHnyW1o0w0a6az/GV8mX+gmRXfmPHL1n0Us
	 YXlzgVAV/cayHyhjYj4NMRyWn9IsDF1Z01Qtbej6qxiaMLcL5QNCNvrTQY8V82I3h7BTQ
	 d22RN2keFIWk2b80QG1WGQdlHU5b0NGgGCCX/E6+S4fM446Y3wGm4fhQReFlp0qSRKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098139;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Zy1RS2gtGT2KDR5m/GatmcUMLC4Oeltlsp9LDypTDXg=;
	b=bTs/FOwzhJSV/7wa/aRXizSVyQATxLLRTtW2hjh1BTsqZZFdlCgtUH+DstdAnQ82r5c1
	 SiNRAttRBbeJcDy5NxJxgbbXAU7yrL2km7o+Mp3IajtdVBzmi0nITdIQvdljnWfFE7rrM
	 mNdzrdMcp8aGc+LqwoGKyPFE9yyoMWzIgyikQg8x/eVZ5klPFNLxRFVpwZ9HEqGefzcGl
	 mLugBxwOuQr9Osp/wHytagCzSXuwkCCWcKmq5mZauLdHb+Qoqv18OnR3JGj5NK45xUo2q
	 dnoBue3lW3Dl4kZNi6LYVy3h8cnlZD3CaLDje0srZPEcyZrmOjHF+LlpQaubjlEogiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Reaasf+Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C06606A31A;
	Thu, 24 Dec 2026 07:42:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Reaasf+Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1269E1F000D9;
	Thu, 24 Dec 2026 07:42:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798098139;
	bh=Zy1RS2gtGT2KDR5m/GatmcUMLC4Oeltlsp9LDypTDXg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Reaasf+QGHIIpOs8vuIoIl6/dN3cA7dpTw/BDDYX2+8nhL3fs7G+RAuLDVMaWl4JQ
	 yM/W61uRgo/Z3cDaHddnuw/bdAxkKcmSIH6NPMElwRjL/mAK/ofZDkqT0+MnzLc2Fn
	 J/ZRVm0C17DE9YLxI/SkQTklv0dP6trS6F+zVPoWdwNL37UI1kUHVlYF1n2Rh1Ebib
	 Cf2CFb75NMV0VQ+uvRVxF7MQOuFKRvz8qQ5dAoWT9hUB86VI8ssQ3nhhSWTKTbqXZd
	 TSQrrdLAP5ZBkJYp6FGfOGlIXNW8M02Hws67ASA7rBcKa4fa7FyqnsWAUO4dOqkIW3
	 HrLLPuFE8ZSLA==
Message-ID: <sashiko-outbox-287020@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/7] Add BCM47622 support to the BCMBCA PMB drivers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ho Jie Feng" <hjf3108@gmail.com>
Cc: mfd@lists.linux.dev, linux-hwmon@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261224073316.285601-1-hjf3108@gmail.com>
References: <20261224073316.285601-1-hjf3108@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 07:42:18 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 1 and 3-7: no issues found.
- Patch 2 ("mfd: bcmbca-pmb: Add BCM47622 support"): 1 potential issue
  (1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224073316.2856=
01-1-hjf3108@gmail.com
