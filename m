Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655565;
	b=nPeUWjRZ5iw7ifxCfw1QnPPtCh0sHHNQstG5+63bd/VOu/igrxoZiep7IL1OFVghYnZE
	 0mkFJxBiPtgTRluYBmOk+cD+eMtBuQhDEAMampVtn5bhug7R22+yCS2qEPmQlX6/EIfKQ
	 f3aLcwAnuM1TvWcciYevDcjMNrm3XZUx7Hd+TJWz/JOMkMUWMhPp4kX3rfyZQ7XyeoJ5l
	 IMKYyZwOIaIvyQ+WKu1lV7tXEaTgx86wBWVuItlu+8pXmFa2PmiatF0B+sC+srT3DaZNh
	 JL64abj3gGofCN5iN5TQHeZSBkeeBeYtmalHmtGASzDedB0s64MwImKcZP7++j8/69Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655565;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ojy0o1zX232QzFNOBeYEI+V7NB0i2lOkuJtj4JgTKAY=;
	b=3dHCMHCzSs6KY7n8sQ2u8wZors5/O5Ku259HbgSyz1ktk4xBrQ23DUdNDOXQ+vpboWzG
	 sC3wNDJZEp/yQInw9o/aFjNlvY5GClGyA493wTpOQbzY6x9zJlz3g8mbjyZEagnP1Xz+r
	 1bjbZCkKiG7AxZmmreD6UMJd/aYo9ke1K9+Ef/PmKC40eZizSRmSKHtMnzLh7p23Ul4Cw
	 GMwjKY8nxByIhDSJTjCta8ZaOK2qTfwPuPhnJ5t1H23CaiPyHAmYcHgJ40AbraN0V7Ot9
	 Sy316i1LwOL1BYh87aCDbxsD2+oxnYXrIf3/trL7U80rjtxKjbGiNK2No/5a/iBVemg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A0JVFgaT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15EBD606A688;
	Mon,  7 Dec 2026 14:59:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A0JVFgaT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FE6F1F00936;
	Mon,  7 Dec 2026 14:59:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655564;
	bh=ojy0o1zX232QzFNOBeYEI+V7NB0i2lOkuJtj4JgTKAY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=A0JVFgaTOkyVU9J+KjYd0Xg2xfwiadbb+8g6JcP1WeFq293w8d7929+ysNFMSgRGm
	 jn23Fglh7L5i/QATFUNFfJW6kVukSR4bqTxFUX4S1v92T/ioyYq775F9UdW5IMOa0c
	 oD9DKf2REK+HGg1AaGWXyKYIwkWyPIxpbbMXbLDfOqLhoz8julwu1SUm07SKSniapu
	 26iEOPop2kOQ+5G7FH/K2Hs8JOo8rTxkWaoHL47Xnz4R9FhNuOGVj5nGitX4yqxTA1
	 J0Q/LvchijYPPOxxmTnIkLF3UXwbHtri9Dqa6nostcoPDSaWT9tLCoAhgD/U9qzEVu
	 vn56mboKxvp4w==
Date: Mon, 7 Dec 2026 08:59:23 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Christopher de Guzman <christopher.deguzman@analog.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>, linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Guenter Roeck <linux@sinkhole.paloaltonetworks.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>, devicetree@vger.kernel.org,
	Frank Li <Frank.Li@nxp.com>, Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH 1/3] dt-bindings: hwmon: ltc2978: Add LT7170L and LT7171L
Message-ID: <179665553181.4061599.15876899287640011931.robh@kernel.org>
References: <20261125-ltc2978-lt7170l-lt7171l-v1-0-7b8d0d5f4266@analog.com>
 <20261125-ltc2978-lt7170l-lt7171l-v1-1-7b8d0d5f4266@analog.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125-ltc2978-lt7170l-lt7171l-v1-1-7b8d0d5f4266@analog.com>


On Wed, 25 Nov 2026 00:47:35 +0800, Christopher de Guzman wrote:
> LT7170L and LT7171L are pin compatible with LT7170 and LT7171 and add
> a pulse-skipping mode for improved light-load efficiency. They report
> the same MFR_SPECIAL_ID and IC_DEVICE_ID as LT7170 and LT7171 and have
> an identical telemetry register set, so document them with a fallback
> to the compatible base part.
> 
> Signed-off-by: Christopher de Guzman <christopher.deguzman@analog.com>
> ---
>  .../devicetree/bindings/hwmon/lltc,ltc2978.yaml    | 73 ++++++++++++----------
>  1 file changed, 40 insertions(+), 33 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

