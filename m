Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798864781;
	b=nkJQp6mS++03quw2Ucz6cFEmxudW4J8OWxRBhvhSycuvqYyFjMVfq0S53rNQHJBEV9/n
	 RZMqh+/IivM15EsVEOKT/LPOuOnYtYxkUNUybVdS9rlHgFl0Wmu5DN6gcX76Re0iDa97C
	 irHd3aeHY17wY4tAiRSntb54uJ3gOaOBr8MgGIJ/zor+p6RcnCwBbIDKnjWUeVdsA6CUK
	 selj40Edf10BFFiTyLUlBsVZ847qIncx3GEyjlPr7TUccDG4HafgJRLI99N7R0XNc6w4Q
	 0dpc9VA9XpUtQsy06HEl12Q9aeSPxsVcpQvr9mKEYnRhm7TVkBpbeUHdnCPCmEehobQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798864781;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=O1mFx1FWAoIRyvqiVhNqTo4R7mRyO73AyDi+FBGc0Xs=;
	b=GL3m3A5tcXIi63DYPx2pR6h5KVMQgCf3zKBCpT2LlWqpahh+phlhlwjocBm6vqOrxPV1
	 t/2IdLmdauD4nLi9ac/LRxXosvDPeakITWPcDD1To1+AT7LChmr4/T45/dAnXTuPcRIUB
	 wX8FS5L4qMpPNbcXU/6wQQ+bOfQzyGfaBqUmDu7WQ6G84cKLPAQNyrw8/Zj2WIt93FG8n
	 tRIaUpt5gkro5g94CVG120f42z9SL3oDBGn2zEh6ZDc8YbpfiVfUUJnhIjRS0gKORWykq
	 WM8UizD//q9IYEkAigvZTt51ovsjjA+8kOPqlHgOMFo1VHXGJAXNUfIsszk6X0wzehw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RJAnR9A1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B814606A684
	for <linux-hwmon@vger.kernel.org>; Sat,  2 Jan 2027 04:39:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RJAnR9A1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CC641F000C4;
	Sat,  2 Jan 2027 04:39:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798864780;
	bh=O1mFx1FWAoIRyvqiVhNqTo4R7mRyO73AyDi+FBGc0Xs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RJAnR9A14dF7RCOcaKqSimBdMP1AsoQFLz9l+JE/MKIJt/E5U4rTQelTHDDo4zb0k
	 zDcciZiwFPNy8FMdiBgNzkP9/MNqn7wnN6NGsqZM+LmvmrHrHHbHi/eYZ7v1zUe5hf
	 9ofMbUzoOhE4QCzydcqjq5jNo9Ea5CEz3klsxza2/kdSF9x157raieupcBrbALIPy0
	 hAsdnJ6HAOzSpSmCADJ30fcwKENnp29p6f0J8GsjS0MZ6E0T7jXumrMaY2SAYB4bYH
	 EjrA0K5YzO1e3RksKwOSkwuK0BqGEnz0T/fgFqtgDMjk9kF9swjvkJuyRau71qSvlw
	 8qxaNqLo2I5JA==
Message-ID: <sashiko-outbox-295168@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] Fix an interpolation overflow and the ncpXXwm474
 table
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mikhail Nezhinsky" <mikhail.nezhinsky@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20270102-ntc-wm474-v2-0-cafc57b2c2c5@gmail.com>
References: <20270102-ntc-wm474-v2-0-cafc57b2c2c5@gmail.com>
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
Date: Sat, 02 Jan 2027 04:39:39 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102-ntc-wm474-=
v2-0-cafc57b2c2c5@gmail.com
