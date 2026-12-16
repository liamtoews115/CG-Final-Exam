Shader "Liam/Water"
{
    Properties
    {
        _MainTex ("Texture", 2D) = "white" {}
        _ScrollX ("Scroll X", Range(-5,5)) = 1
        _ScrollY ("Scroll Y", Range(-5,5)) = 1
    }

    SubShader
    {
        Tags { "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" }

        Pass
        {
            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag

            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            struct Attributes
            {
                float4 positionOS : POSITION;  
                float2 uv : TEXCOORD0;         
            };

            struct Varyings
            {
                float4 positionHCS : SV_POSITION;
                float2 uv : TEXCOORD0;            
            };

            TEXTURE2D(_MainTex);
            SAMPLER(sampler_MainTex);

            float _ScrollX;
            float _ScrollY;
            
           CBUFFER_START(UnityPerMaterial)
                float4 _MainTex_ST;
            CBUFFER_END

            Varyings vert(Attributes IN)
            {
                Varyings OUT;
                OUT.positionHCS = TransformObjectToHClip(IN.positionOS.xyz);

                OUT.uv = TRANSFORM_TEX(IN.uv, _MainTex);
                return OUT;
            }

            half4 frag(Varyings IN) : SV_Target
            {
                float2 scrolledUV = IN.uv + float2(_ScrollX, _ScrollY) * sin(_Time.y);

                half4 finalTex = SAMPLE_TEXTURE2D(_MainTex, sampler_MainTex, scrolledUV);

                half4 finalColor = (finalTex) * 0.5;
                
                return finalColor;
            }

            ENDHLSL
        }
    }
}