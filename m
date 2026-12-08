Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732604;
	b=dRNHmqGX3tcSPmD9y/ZGklgo9KT8jcBw2q3V3RV6Ztu7jaPkdc5pNMm9EIbVNh8kqvdF
	 Rt+K395p4RR04F3iXIs+Mb3/HIj3BcSUXmmPzY3IUF0J/ql5plX8gTLSgpIQmf1Rp9yRe
	 /0XMYpEtP+JAG00GsRHTsPhPDcyfWXaMKPGj8FszjolM+7kF7bbkzPHKz9mYJD54FFtyO
	 YmQ3M65ctkkSf9jShycchVZn3LdM3mVOmiFtUxyeRkkvhNUGnl2AVTFGtlk66s6ZBNT8X
	 LhEWGH3tovDb9t6+Biaa02uhVd203+W0fOB6Vix/g6qYWc5EzJDZDi7UL4EE9gJjOkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732604;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LZntd0J61H5R1yZLcVU2sj5+5rJ6gFW7+da0BR0BvfM=;
	b=HrmFwLcJNITCMWEniVJQlfwrwfMtVwHheR3fYiIn9Q9YW1D13RESE6aELHrBSBHCJeqq
	 O5rMiaK1rezK2ai0Cdtl40pDSmNE7GXao8m58sZtyBNyFFCAwByceu6AQop9L86drMbM0
	 8uO/2lKha/MHWysd1uYT9li7uoq0wCggD/id2Y+3BhqeKeUsyYdRJgP9jrYo2Gwcc9kXL
	 eyxluimSpLTJFfbGdI9QaDKXTSfDu0HVxDuU7HaA3OTzi8IF1RMjBVb3WlTWLLEtOlVkb
	 5g8wiz4vx5c/OKX2ZQvN2k5SBX+PYjdmemHRLBWoYYPV2gS12yOp34iJC/jtCBDU78A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bVtlj7++;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF35D606A31D;
	Tue,  8 Dec 2026 12:23:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bVtlj7++
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A520E1F0092B;
	Tue,  8 Dec 2026 12:23:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732603;
	bh=LZntd0J61H5R1yZLcVU2sj5+5rJ6gFW7+da0BR0BvfM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bVtlj7++0bw2B+ldWbxN59mPZpDhWeqkk+ftXmhiHO7CqvOH6Xnc4wCdbvqWuWD1e
	 tUJ6JIbEBnnPFLtD1zOqOVMM4BPEkK/Am3CmC0pcvKfaTci3ZF2oHbyERyDytVcLax
	 oDzsn1fXxZAkbeYQGJ9nvO5gOyRfyjfyng45/arGmNM8U/GerEQF+nO0trDF+qIy63
	 /4GWj4avBz4XxmMRA0+MVitXpIJ2UhuxULD/LKyo2zurXykJVALb3jEGfBpiJrZsBE
	 ifnHfuhnYKI5Sx9WGjNRL1h7ReZJ0LgBpGGu4+LMGJ/B8XNwmR8DUJ44z5zD6F3nr8
	 7u0HiQk5x8ILA==
Message-ID: <sashiko-outbox-256452@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/2] Introduce cros_ec power monitoring
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daniel Balint" <dbalint@google.com>
Cc: mfd@lists.linux.dev, linux-hwmon@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261208115556.3427527-1-dbalint@google.com>
References: <20261208115556.3427527-1-dbalint@google.com>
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
Date: Tue, 08 Dec 2026 12:23:23 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("iio: adc: add cros_ec_pwrmon driver"): 6 potential issues (1
  High, 4 Medium, 1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208115556.3427=
527-1-dbalint@google.com
