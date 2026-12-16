Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413231;
	b=NS09iuqhTwlef/9iFmY1QUfVPIp3O6ehFJRP0jEI02UFZNKTlXbPYKR/Ago0xmhCfZi9
	 0uh0e3W9URNhHilvYPkE6yLNVq17vBXoyo5g2PAQp0OUNahDsb+dCjDV7ClZJNJec2q4M
	 wK//9AbPeGUDWx7Zq4wmBEckw/za+i32BwzS+A+/vjywzF4W5HFof23KV36OT39t9VJ6w
	 7Z2v/2V29XKrKNuiydgYNx6Cejm0fDcJAtwnRZe5Klewwt8rg9bS7vKa6h8AMcWV8mqcF
	 stujMKGQXONp/FVmtRmf8yFswzcQOQZvZzUhV1nhteom3hAs6ll+Gf7RvsX1DeG+ndQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413231;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=FW4UiZJ8wxizWXd1LNtgrEosrjwBGp/XyJG5Sai3B0s=;
	b=HaKO0Dadllc/OtK3u0A0PIKsyy0QCIPkeXdeU+zz9lM59CkBPeORwxnNot7hpKHyc/h0
	 0THImSJ0cz2NdwNUGtxg2z9YzJwtJ53ZkjF4KxlhLSeKM43yF0Be9/sIdODbUc8ZPNyv+
	 bDcZC8uUU7AMYDGjX+TlqcG3S/HMXQdTkHzNXQPiok3nAn/irVWDVwPv6RvdGNfplP4At
	 wMLh/71kfDJ7+0wgaJLUNJXLY1pqIC6ucKM3I8NLbcc8Q1ZJ3mmj2u3i+Uw/lgZtGkTDY
	 rYyLx0PPR0TooSFlVlrEteLLyktnKK1k9nk1uerCY1I4NQh23BPvt5VXSAy1F9BSbkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cdFFdwRV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B782606A320;
	Wed, 16 Dec 2026 09:27:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cdFFdwRV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 326131F01565;
	Wed, 16 Dec 2026 09:27:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797413230;
	bh=FW4UiZJ8wxizWXd1LNtgrEosrjwBGp/XyJG5Sai3B0s=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=cdFFdwRVdM4NP550l8uj5hMIH3mDW/m7xzaYkoyN++S+WghhF1R5fa7ar+myxx09j
	 gf62bFIH1rt6nNhZgJHRub1Cqt76xTMpY/V5P7vBO8ZVsODkccDNxeaOcH+ot9qvi1
	 5jcftPGAcDOYpuhuYKK172LxVaO9izMs2HGW6fJrlxDsFIMKtw2SR9D7vATguSzBtk
	 QRjRMv2T1OCnc6GIHMHf4jxvtwN4BkjDJjuNnPJQhRk+WbE0v/eT4EuVxhdsdmBq+X
	 RT79CsBgzOeMR6KxPkAcuy+PF4x6BqNe8qBJQbiQeLRFdWQFyl0HG4bImx1MgWorJa
	 otUaFJfq+U+2w==
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/2] dt-bindings: hwmon: add DS1621 family to
 trivial-devices
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Miao Tianzhong <3514767322@qq.com>
Cc: Guenter Roeck <linux@roeck-us.net>, linux-hwmon@vger.kernel.org, 
 devicetree@vger.kernel.org, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261215-ds1621-v1-v1-1-eefe242a5fb8@qq.com>
References: <20261215-ds1621-v1-v1-0-eefe242a5fb8@qq.com>
 <20261215-ds1621-v1-v1-1-eefe242a5fb8@qq.com>
Date: Wed, 16 Dec 2026 10:27:07 +0100
Message-Id: <179741322748.18224.7171115782085786298.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-15 13:31 +0800, Miao Tianzhong wrote:
> Add compatible strings for the DS1621, DS1625, DS1721 and DS1731 digital
> thermometers and thermostats to trivial-devices.yaml. DS1631 is already
> listed there.
> 
> Signed-off-by: Miao Tianzhong <3514767322@qq.com>
> ---
>  Documentation/devicetree/bindings/trivial-devices.yaml | 8 ++++++++
>  1 file changed, 8 insertions(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
