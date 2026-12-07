Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647406;
	b=IVBNydr7TweM7/Ygav8fEUGxowNhRZBScrRnTTEXhDCO77g6yL5HyBEofS/fAQDdVzAm
	 6fDWvp0gD0KpqYkHctWc4kVwP+A1kKGQFai8sKXmV8sqG8QVlyg7hrBsou/iZz+rNFp0x
	 EpNs4dqaJAfB8TG8chYKKBm8i8wfcg4YvTmgVR+iZN2SFwbbd/rWoyQxWqBaw+7SEP0wh
	 zznA+HEnm70u3wOa9uChKkPpUPGEQqHaAuvj9FVozd5ane6cJLy39v3y0hV+DnsA4Y3SA
	 Lerd3bXWhJ9mVQAAgFbkU2hN+S1pTnXKt2Ji7PKE6QRH54fNbJ0jAtaYF6/oo9n/J4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647406;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=zArRECp07IU2wLxYdbxzFkC5+L/hB7pwjYnmEdK9mBs=;
	b=C6XumAHCilttycj8TMMbffG5N5KrsfxNBJUqcncwdjOuMTsSxEu4ByeIbFL/YmbbVE1e
	 mXjjqnBHc32x918eG2sQIQfISdcPwOcT9iEuDxx9BX8rImmdLY3JBIDAJjKlthK5zTzsx
	 +ssifqghyofVf/oR0zS6yTu7OriP+lcqTJfEm+hldb6fYBcfW2ysUofsAPvINcTsVS6zU
	 WR9jCsCh6MdMQFi6HQhMQ7hrnnC6Vhg15BLfzPelvilov1xhGArJ9aHGYw1V4pIB/Q5Sc
	 RB7UhUmXWrN19npFbu3qEne+PLkoo347/iWOmO6JDemRJ8Y5P+mI45Ry/cIy9mEYikQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=JWpZFImG;
	arc=none smtp.remote-ip=212.27.42.6
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [212.27.42.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C60606A31D;
	Mon,  7 Dec 2026 12:43:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50C60606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=JWpZFImG
Received: from L30177.local (unknown [78.242.207.27])
	(Authenticated sender: vjardin@free.fr)
	by smtp6-g21.free.fr (Postfix) with ESMTPSA id 23644780504;
	Mon,  7 Dec 2026 13:43:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1796647397;
	bh=ROZz0ZlzXDkd8v21lL5fdT644ZcRgdOQu4Oj5hdTBvc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=JWpZFImG5Plhp7mZ5e/OAqpfB9LNORbux+Jue6vE8LrZjR0dyfRhqmhXsP9WzV24i
	 A8VoHOwePkwITm8Mq3cVpdkzyOer/RH1S67KQr1SVEhkE89FSSqXaSGW8bZycStVIU
	 tOgoEtNkDQNUqtx84xVxuN/tuCb+iRaE4MZsTZFuH447azPv2usNNGo9uiJN6hbwWb
	 Ce0ILZ6QS9qRecWea/RKmSwI+YNl/pGa/eLFgosLUEoLYp9f0b7Mt6Ih6S6s7rKeOG
	 j7tnMj52mhvk0YcXkkPWxmd5+2DL7b72Qne4mMb/fw+ScMa/duUkATjNCpR9KxGRZl
	 12Bg4IIHtl5yQ==
Date: Mon, 7 Dec 2026 13:43:02 +0100
From: Vincent Jardin <vjardin@free.fr>
To: Wensheng Wang <wenswang@yeah.net>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	linux@roeck-us.net, corbet@lwn.net, skhan@linuxfoundation.org,
	rdunlap@infradead.org, devicetree@vger.kernel.org,
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: hwmon: Add MPS mpq8746
Message-ID: <axap1kFWLLkzytvV@L30177.local>
References: <20261207084012.1430605-1-wenswang@yeah.net>
 <20261207084202.1430938-1-wenswang@yeah.net>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261207084202.1430938-1-wenswang@yeah.net>

Hi,

On Mon, Dec 07, 2026 at 04:42:01PM +0800, wenswang@yeah.net wrote:
> +            # Monolithic Power Systems Inc. digital step-down converter mpq8746
> +          - mps,mpq8746

Does the MPQ8746 have the VOUT_SCALE_LOOP command of the MPQ8785 and
MPQ8646, set from the output feedback divider ?

Those parts are in hwmon/pmbus/mps,mpq8785.yaml with the
mps,vout-fb-divider-ratio-permille property, which trivial-devices.yaml
cannot carry. If the MPQ8746 has it too, then should it be added there
instead ?

Thank you,
  Vincent
